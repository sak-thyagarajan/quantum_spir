---
name: adversarial-analysis
description: "Search for attacks, strategic deviations, counterexamples and assumption failures in a candidate cryptographic construction or theorem."
---

# Adversarial Analysis

Follow the project instructions in `AGENTS.md` and preserve the project security model.

1. Fix the exact candidate, adversarial resources and winning condition. Separate attacks inside the model from concerns outside the model.
2. Enumerate relevant failure surfaces: malformed or adaptive inputs, reused setup, correlated randomness, aborts, collusion, scheduling, leakage, entangled states, quantum queries, and strategic deviations, as appropriate.
3. Try minimal instances and boundary parameters. Construct explicit adversarial strategies or counterexamples. Derive success probabilities, advantages, utility gains or violation conditions.
4. Use symbolic or numerical tools when useful; record reproducible parameters and distinguish exact from approximate evidence.
5. If an attack is found, identify the exact property violated and whether a repair preserves the objective. If none is found, record the explored attack space and do not infer security.
6. Preserve failed candidates or attacks in `FAILURES.md` and substantial reviews in `reviews/` with links to the relevant IDs.
