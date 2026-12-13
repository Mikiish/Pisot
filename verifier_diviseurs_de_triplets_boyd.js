"use strict";

const assert = require("node:assert/strict");
const maxA = 1n << 24n;
const radiusDen = 1n << 53n;
const maxSteps = 120;
const halfUp = (x, y) => (2n * x + y) / (2n * y);
const nextBoyd = (a, b) => halfUp(b * b, a);
const reference = [7n, 15n];
while (reference.length <= 65) {
    reference.push(nextBoyd(reference.at(-2), reference.at(-1)));
}
const anchor = reference[64];
const center = reference[65] * radiusDen;
const D = anchor * radiusDen;
const L = center - anchor;
const U = center + anchor;
assert(L > 2n * D && anchor > radiusDen);

function distanceNumerator(a, b) {
    const above = D * b - U * a;
    if (above > 0n) return above;
    const below = L * a - D * b;
    return below > 0n ? below : 0n;
}

function gcd(a, b) {
    while (b !== 0n) [a, b] = [b, a % b];
    return a;
}

const rejections = Array(maxSteps).fill(0);
const survivors = [];
let startsTested = 0;
let scalesTested = 0;
let maxScale = 0n;
let maxInitial = 0n;
let zeroI = 0;
let firstUnbounded = 0;
let longest = 0;

for (let A = 1n; A <= maxA; A++) {
    const B = halfUp(L * A, D);
    assert(B === halfUp(U * A, D));
    const d0 = distanceNumerator(A, B);
    if (d0 === 0n) firstUnbounded++;
    // Any g >= 2 requires both distances to be strictly below 1/4.
    if (4n * d0 >= D) continue;
    const C = nextBoyd(A, B);
    const I = A * C - B * B;
    if (I === 0n) zeroI++;
    // -A/2 < g I <= A/2 is equivalent to gC = R(g B^2/A).
    if (4n * I > A || -4n * I >= A) continue;
    const d1 = distanceNumerator(B, C);
    if (4n * d1 >= D) continue;
    const bounds = [];
    if (d0) bounds.push((D - 1n) / (2n * d0));
    if (d1) bounds.push((D - 1n) / (2n * d1));
    if (I > 0n) bounds.push(A / (2n * I));
    if (I < 0n) bounds.push((A - 1n) / (-2n * I));
    assert(bounds.length > 0, "Les trois contraintes laissent g non borné");
    const limit = bounds.reduce((a, b) => a < b ? a : b);
    startsTested++;
    if (limit > maxScale) maxScale = limit;
    if (limit * A > maxInitial) maxInitial = limit * A;
    for (let g = 2n; g <= limit; g++) {
        scalesTested++;
        const first = g * A;
        const second = g * B;
        let a = second;
        let b = g * C;
        // Pairs 0 and 1 already passed. Test pairs 2,...,119.
        let n = 2;
        for (; n < maxSteps; n++) {
            [a, b] = [b, nextBoyd(a, b)];
            if (2n * distanceNumerator(a, b) >= D) {
                rejections[n]++;
                break;
            }
        }
        if (n !== maxSteps) continue;
        while (reference.at(-1) <= first) {
            reference.push(nextBoyd(reference.at(-2), reference.at(-1)));
        }
        const j = reference.indexOf(first);
        assert(j >= 0 && reference[j + 1] === second, "Germe survivant hors référence");
        let k = j;
        while (true) {
            if (k === reference.length) {
                reference.push(nextBoyd(reference.at(-2), reference.at(-1)));
            }
            if (reference[k] % g !== 0n) break;
            k++;
        }
        const length = k - j;
        assert(length >= 3);
        longest = Math.max(longest, length);
        const content = gcd(first, gcd(second, g * C));
        survivors.push({j, A: String(A), g: String(g), gcd3: String(content), length});
    }
}
console.log({startsTested, scalesTested, maxScale, maxInitial, zeroI, firstUnbounded,
    lastRejectedPair: rejections.findLastIndex(x => x > 0), longest});
console.table(survivors);
assert.equal(firstUnbounded, 0);
assert.equal(scalesTested, 5081715);
assert.deepEqual(survivors.map(({j, g, length}) => [j, g, length]), [
    [13, "2", 7], [14, "2", 6], [15, "2", 5], [16, "2", 4], [17, "2", 3],
]);
