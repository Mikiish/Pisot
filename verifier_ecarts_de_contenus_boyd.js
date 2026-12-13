"use strict";

// Différences de hauteurs normalisées, au rapport précis de E(7,15).
const assert = require("node:assert/strict");
const maxGap = 2 ** 24;
const depth = 60;
const referenceIndex = 140;
const round = (p, q) => (2n * p + q) / (2n * q);
const reference = [7n, 15n];
while (reference.length <= referenceIndex + 1) {
    reference.push(round(reference.at(-1) ** 2n, reference.at(-2)));
}
const D = 2n * reference[referenceIndex];
const L = 2n * reference[referenceIndex + 1] - 1n;
const U = L + 2n;
const DD = D * D;
const LL = L * L;
const UU = U * U;
assert(L > 2n * D);

function successor(a) {
    const b = round(L * a, D);
    assert.equal(b, round(U * a, D));
    return b;
}

function curvatureLowerBound(a, b, c) {
    // Both endpoints are multiplied by D^2.
    const left = DD * c - 2n * U * D * b + LL * a;
    const right = DD * c - 2n * L * D * b + UU * a;
    return left > -right ? left : -right;
}

// For pairs (2,2) and (2,3), the necessary upper bounds on
// |(S-beta)^2 z_n| are respectively 1/2 + 1/(8*2^n)
// and 5/12 + 13/(144*2^n).
const pairs = [[2, 2], [2, 3]];
const survivors = [[], []];
const last = [-1, -1];
const rejectionsAt = pairs.map(() => Array(depth + 1).fill(0));
for (let h = 1; h <= maxGap; h++) {
    let a = BigInt(h);
    let b = successor(a);
    let alive = [true, true];
    for (let n = 0; n <= depth; n++) {
        const c = successor(b);
        const magnitude = curvatureLowerBound(a, b, c);
        const scale = 1n << BigInt(n);
        const fails = [
            8n * scale * magnitude > (4n * scale + 1n) * DD,
            144n * scale * magnitude > (60n * scale + 13n) * DD,
        ];
        for (let i = 0; i < pairs.length; i++) {
            if (alive[i] && fails[i]) {
                alive[i] = false;
                last[i] = Math.max(last[i], n);
                rejectionsAt[i][n]++;
            }
        }
        if (alive.every(x => !x)) break;
        a = b;
        b = c;
    }
    for (let i = 0; i < pairs.length; i++) {
        if (alive[i]) survivors[i].push(h);
    }
}
for (let i = 0; i < pairs.length; i++) {
    assert.equal(rejectionsAt[i].reduce((a, b) => a + b) + survivors[i].length, maxGap);
    console.log("contenus", pairs[i], "dernier rejet", last[i], "écarts restants", survivors[i]);
}

const shortReference = reference.filter(x => x <= BigInt(maxGap));
assert.deepEqual(survivors[0], shortReference.map(Number));
assert.deepEqual(survivors[1], []);
let lastSumRejection = -1;
for (let i = 0; i < shortReference.length; i++) {
    for (let j = i; j < shortReference.length; j++) {
        let n = 0;
        for (; n <= depth; n++) {
            const a = reference[i + n] + reference[j + n];
            const b = reference[i + n + 1] + reference[j + n + 1];
            const c = reference[i + n + 2] + reference[j + n + 2];
            const scale = 1n << BigInt(n);
            if (8n * scale * curvatureLowerBound(a, b, c) > (4n * scale + 1n) * DD) break;
        }
        assert(n <= depth, "Somme de queues admise par le crible");
        lastSumRejection = Math.max(lastSumRejection, n);
    }
}
console.log("dernier rejet pour la somme de deux queues", lastSumRejection);
