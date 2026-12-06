---
name: proof-development
description: "Develop mathematical proofs, lemmas, cryptographic reductions, quantum security arguments or game theoretic equilibrium arguments from a precise statement."
---

# Proof Development

Follow the project instructions in `AGENTS.md` and preserve the project security model.

1. Write the theorem with explicit quantifiers, model, assumptions and parameter regimes. State the desired claim before choosing the proof technique.
2. Identify dependencies and verified source results. Decompose the theorem into intermediate lemmas and proof obligations.
3. For reductions, specify challenger and adversary interfaces, simulation, distributions, hybrid transitions, advantage and running time. For game theory, specify deviations, utilities, equilibrium and coalition scope. For quantum arguments, include joint states and untouched reference registers when relevant.
4. Derive each nontrivial implication. Check limiting regimes, zero or extremal values, independence, conditioning, adaptive choices and uniformity. Do not treat a plausible step as proven.
5. Record obligations as established, conditional or open with exact evidence. Use symbolic or formal checks only where they add value, noting their scope.
6. Write the proof record using `proofs/PROOF_TEMPLATE.md`. Request independent review of substantial claims. Return the theorem, proof and remaining gaps separately.
