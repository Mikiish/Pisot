"use strict";

// z_k=T_beta^k(2u_n). Les corrections z_k-2u_{n+k} évitent de
// multiplier une approximation fixe de beta par un entier exponentiel.
const assert = require("node:assert/strict");
const [first = 512, stop = 65536, steps = 48] = process.argv.slice(2).map(Number);
assert([first, stop, steps].every(Number.isSafeInteger) && first >= 0 && stop > first && steps >= 2);
const bits = 112n;
const G = 1n << bits;
const G2 = G * G;
const end = Math.max(150, stop + steps + Number(bits) + 2);
const u = [7n, 15n];
const det = [];
for (let i = 0; i < end; i++) {
    const square = u[i+1] * u[i+1];
    const c = (square + u[i] / 2n) / u[i];
    det.push(c * u[i] - square);
    u.push(c);
}
function floorDiv(a, b) { return a >= 0n ? a / b : -((-a + b - 1n) / b); }
function ceilDiv(a, b) { return -floorDiv(-a, b); }
// G*beta appartient à [L,U] et G*(u_{i+1}-beta*u_i) à [low[i],high[i]].
const L = floorDiv(G * (2n * u[141] - 1n), 2n * u[140]);
const U = ceilDiv(G * (2n * u[141] + 1n), 2n * u[140]);
const low = [], high = [];
low[end] = -G/2n;
high[end] = G/2n;
for (let i = end - 1; i >= first; i--) {
    low[i] = floorDiv(u[i] * low[i+1] - G * det[i], u[i+1]);
    high[i] = ceilDiv(u[i] * high[i+1] - G * det[i], u[i+1]);
}
function correction(n, c) {
    const p = (c >= 0n ? L : U) * c - 2n * high[n];
    const q = (c >= 0n ? U : L) * c - 2n * low[n];
    const next = (p + G/2n) >> bits;
    assert.equal(next, (q + G/2n) >> bits, "Arrondi ambigu");
    // Bornes pour G*(z_{k+1}-beta*z_k).
    return [next, G * next - q, G * next - p];
}
const levels = [2n, 4n, 8n];
const results = levels.map(() => ({early:0, histogram:Array(steps).fill(0), last:[], unresolved:0}));
for (let n = first; n < stop; n++) {
    let c = 0n, prevLow, prevHigh;
    const alive = levels.map(() => true);
    const phases = levels.map(() => true);
    for (let k = 0; k <= steps; k++) {
        const [next, eLow, eHigh] = correction(n+k, c);
        c = next;
        if (k <= 1) {
            const bound = eLow > -eHigh ? eLow : -eHigh;
            levels.forEach((g, i) => { if (g * bound >= G) phases[i] = false; });
        }
        if (k >= 1) {
            const lo = G * eLow - (prevHigh >= 0n ? U : L) * prevHigh;
            const hi = G * eHigh - (prevLow >= 0n ? L : U) * prevLow;
            const bound = lo > -hi ? lo : -hi;
            levels.forEach((g, i) => {
                if (!alive[i]) return;
                // |(S-beta)^2 z| <= 1/g + 1/(4 g^2 * 2^(k-1)).
                // Les corrections quadratiques des germes sont positives.
                const scale = 4n * g * g * (1n << BigInt(k-1));
                if (scale * bound > (scale/g + 1n) * G2) {
                    results[i].histogram[k-1]++;
                    results[i].last[k-1] = n;
                    alive[i] = false;
                }
            });
        }
        prevLow = eLow;
        prevHigh = eHigh;
        if (k >= 1 && alive.every(x => !x)) break;
    }
    levels.forEach((g, i) => {
        if (!phases[i]) results[i].early++;
        if (alive[i]) results[i].unresolved++;
    });
}
console.log("E(7,15), h=2u_n,", first, "<= n <", stop, ",", steps, "courbures, bits", String(bits));
// Contrôle des pires cas sans les corrections c ni la descente sur les défauts.
// On applique directement les extrémités (P+-1)/D à l'entier géant z.
function directWitness(n, g, max) {
    const D = 2n * u[end], P = 2n * u[end+1], Q = D * D;
    function successor(z) {
        const a = ((P-1n)*z + D/2n)/D;
        const b = ((P+1n)*z + D/2n)/D;
        assert.equal(a,b);
        return a;
    }
    let a = 2n * u[n], b = successor(a);
    for (let k = 0; k <= max; k++) {
        const c = successor(b);
        const center = D * (D*c - P*b) - P * (D*b - P*a);
        const residual = P*a - D*b;
        const error = 2n*(residual < 0n ? -residual : residual) + a;
        const absolute = center < 0n ? -center : center;
        const scale = 4n * g * g * (1n << BigInt(k));
        if (scale * (absolute-error) > (scale/g+1n)*Q) return k;
        assert(scale * (absolute+error) <= (scale/g+1n)*Q, "Seuil indécidé dans le contrôle");
        a = b;
        b = c;
    }
    return -1;
}
levels.forEach((g, i) => {
    const {early,histogram,last,unresolved} = results[i];
    const max = histogram.findLastIndex(x => x > 0);
    assert.equal(histogram.reduce((a,b) => a+b, 0) + unresolved, stop-first);
    if (max >= 0) assert.equal(directWitness(last[max], g, max), max);
    console.log("g", String(g), "rejets par deux premiers défauts", early,
        "non rejetés par les courbures", unresolved, "dernier rang nécessaire", max,
        "dernier départ à ce rang", last[max], "histogramme", histogram.slice(0,max+1).join(","));
});
