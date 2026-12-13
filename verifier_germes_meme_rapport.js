"use strict";

const assert = require("node:assert/strict");

const maximumStart = 2 ** 24;
const testLength = 25;
const referenceIndex = 64;
const radiusDenominator = 2n ** 53n;
const errorDenominator = 20n;
const intervalCheckThreshold = 8;

function roundQuotient(numerator, denominator) {
    return (2n * numerator + denominator) / (2n * denominator);
}

function nextBoydTerm(first, second) {
    return roundQuotient(second * second, first);
}

const reference = [7n, 15n];
while (reference.length <= referenceIndex + 1) {
    const index = reference.length;
    reference.push(nextBoydTerm(reference[index - 2], reference[index - 1]));
}

const anchor = reference[referenceIndex];
const successor = reference[referenceIndex + 1];
const denominator = anchor * radiusDenominator;
const lower = successor * radiusDenominator - anchor;
const upper = successor * radiusDenominator + anchor;

// The reference ratio lies within 1/(2*anchor) of successor/anchor.
assert(anchor > radiusDenominator);
assert(8n * lower > 17n * denominator);
assert(15n * upper < 32n * denominator);

function excludesSmallDefect(a, b) {
    // Either b-beta*a or beta*a-b exceeds (1+beta)/20 throughout the box.
    const above = (errorDenominator * b - 1n) * denominator > (errorDenominator * a + 1n) * upper;
    const below = (errorDenominator * a - 1n) * lower > (errorDenominator * b + 1n) * denominator;
    return above || below;
}

function compareFractions(first, second) {
    const difference = first[0] * second[1] - second[0] * first[1];
    return difference < 0n ? -1 : difference > 0n ? 1 : 0;
}

function raiseLowerBound(bound, candidate) {
    return compareFractions(bound, candidate) < 0 ? candidate : bound;
}

function lowerUpperBound(bound, candidate) {
    return compareFractions(bound, candidate) > 0 ? candidate : bound;
}

function simpleFractionInInterval(intervalLower, intervalUpper) {
    if (compareFractions(intervalLower, intervalUpper) === 0) {
        return intervalLower;
    }
    const [numerator, lowerDenominator] = intervalLower;
    let scale = 1n;
    while (true) {
        const roundedUp = (numerator * scale + lowerDenominator - 1n) / lowerDenominator;
        const candidate = [roundedUp, scale];
        if (compareFractions(candidate, intervalUpper) <= 0) {
            return candidate;
        }
        scale *= 2n;
    }
}

const expectedSuccessors = new Map();
for (let index = 0; reference[index] <= BigInt(maximumStart); index++) {
    expectedSuccessors.set(reference[index], reference[index + 1]);
}

const rejectedAt = Array(testLength).fill(0);
const survivingStarts = new Map();
const survivorWitnesses = [];
let lastSmallDefectFailure = 0;
let longestDivisibleWindow = 0;
let longestDivisibleStart;
let longestPossibleWindow = intervalCheckThreshold;
let longestCertifiedWindow = 0;
let longestWitness;
let longestWitnessTerms;
for (let start = 1; start <= maximumStart; start++) {
    const first = BigInt(start);
    const initialSuccessor = roundQuotient(lower * first, denominator);
    const upperSuccessor = roundQuotient(upper * first, denominator);
    assert.equal(initialSuccessor, upperSuccessor, `Successeur ambigu pour ${start}`);

    let a = first;
    let b = initialSuccessor;
    let index = 0;
    let firstSmallDefectFailure;
    let divisibleLengthBound;
    for (; index < testLength; index++) {
        if (firstSmallDefectFailure === undefined && excludesSmallDefect(a, b)) {
            firstSmallDefectFailure = index;
        }
        // Check whether [lower*a/denominator, upper*a/denominator]
        // intersects the closed interval [b-1/2, b+1/2].
        const above = (2n * b - 1n) * denominator > 2n * upper * a;
        const below = (2n * b + 1n) * denominator < 2n * lower * a;
        // After division by any common divisor g >= 2, the first-order
        // error relative to beta has modulus < 1/4 at every internal pair.
        if (divisibleLengthBound === undefined) {
            const missesQuarter = (4n * b - 1n) * denominator > 4n * upper * a
                || (4n * b + 1n) * denominator < 4n * lower * a;
            if (missesQuarter) {
                divisibleLengthBound = index + 1;
            }
        }
        if (above || below) {
            rejectedAt[index]++;
            break;
        }
        const next = nextBoydTerm(a, b);
        if (divisibleLengthBound === undefined) {
            const determinant = a * next - b * b;
            if (4n * determinant > a || 4n * determinant < -a) {
                divisibleLengthBound = index + 2;
            }
        }
        a = b;
        b = next;
    }
    assert(divisibleLengthBound !== undefined, 'Aucun témoin contre le diviseur commun');
    if (divisibleLengthBound > longestDivisibleWindow) {
        longestDivisibleWindow = divisibleLengthBound;
        longestDivisibleStart = first;
    }
    if (start >= 4) {
        assert(firstSmallDefectFailure !== undefined, `Aucun témoin d'excursion pour ${start}`);
        lastSmallDefectFailure = Math.max(lastSmallDefectFailure, firstSmallDefectFailure);
        if (firstSmallDefectFailure >= intervalCheckThreshold) {
            let possibleLower = [errorDenominator * first - 1n, errorDenominator];
            let possibleUpper = [errorDenominator * first + 1n, errorDenominator];
            let uniformLower = possibleLower;
            let uniformUpper = possibleUpper;
            let lowerPower = 1n;
            let upperPower = 1n;
            let denominatorPower = 1n;
            const terms = [first];
            let previous = first;
            let current = initialSuccessor;
            for (let index = 1; index <= firstSmallDefectFailure; index++) {
                lowerPower *= lower;
                upperPower *= upper;
                denominatorPower *= denominator;
                const leftNumerator = (errorDenominator * current - 1n) * denominatorPower;
                const rightNumerator = (errorDenominator * current + 1n) * denominatorPower;
                const leftDenominator = errorDenominator * lowerPower;
                const rightDenominator = errorDenominator * upperPower;
                possibleLower = raiseLowerBound(possibleLower, [leftNumerator, rightDenominator]);
                possibleUpper = lowerUpperBound(possibleUpper, [rightNumerator, leftDenominator]);
                if (compareFractions(possibleLower, possibleUpper) > 0) {
                    break;
                }
                terms.push(current);
                longestPossibleWindow = Math.max(longestPossibleWindow, terms.length);
                uniformLower = raiseLowerBound(uniformLower, [leftNumerator, leftDenominator]);
                uniformUpper = lowerUpperBound(uniformUpper, [rightNumerator, rightDenominator]);
                if (terms.length > longestCertifiedWindow && compareFractions(uniformLower, uniformUpper) <= 0) {
                    longestCertifiedWindow = terms.length;
                    longestWitness = simpleFractionInInterval(uniformLower, uniformUpper);
                    longestWitnessTerms = terms.slice();
                }
                const next = nextBoydTerm(previous, current);
                previous = current;
                current = next;
            }
        }
    }
    if (index === testLength) {
        survivingStarts.set(first, initialSuccessor);
        survivorWitnesses.push(firstSmallDefectFailure);
    }
}

assert.deepEqual(survivingStarts, expectedSuccessors);
assert.equal(rejectedAt.reduce((total, count) => total + count, 0), maximumStart - survivingStarts.size);
assert.equal(lastSmallDefectFailure, 14);
assert.equal(longestPossibleWindow, 12);
assert.equal(longestDivisibleWindow, 12);
console.log(`Longueur au plus pour un diviseur commun g >= 2 : ${longestDivisibleWindow}, départ normalisé : ${longestDivisibleStart}`);
assert.equal(longestCertifiedWindow, longestPossibleWindow);
console.log(`Boîte fermée : [${lower}/${denominator}, ${upper}/${denominator}]`);
console.log(`Centre : ${successor}/${anchor}, demi-largeur : 1/${radiusDenominator}`);
console.log(`Départs : ${maximumStart}, contraintes : ${testLength}, successeurs initiaux ambigus : 0`);
console.log(`Rejets par rang : ${rejectedAt.join(", ")}`);
console.log(`Départs survivants (${survivingStarts.size}) : ${[...survivingStarts.keys()].join(", ")}`);
console.log(`Premiers témoins d'excursion pour les départs survivants : ${survivorWitnesses.join(", ")}`);
console.log(`Dernière paire testée nécessaire pour l'excursion : ${lastSmallDefectFailure}`);
console.log(`Longueur possible au plus : ${longestPossibleWindow}`);
console.log(`Longueur certifiée uniformément : ${longestCertifiedWindow}`);
console.log(`Multiplicateur témoin : ${longestWitness?.join("/")}`);
console.log(`Arrondis du témoin : ${longestWitnessTerms?.join(", ")}`);
