---
name: complexity-analysis
description: "Derive and compare asymptotic and concrete resource costs of theoretical cryptographic constructions and protocols."
---

# Complexity Analysis

Follow the project instructions in `AGENTS.md` and preserve the project security model.

1. Fix parameters, security level, primitive costs, data sizes and adversary or network assumptions. State any missing quantities symbolically.
2. Count primitive operations, bits or qubits, rounds, storage, setup, preprocessing, online work, verification and amortisation separately where relevant.
3. Distinguish worst case, expected and amortised costs. Include reduction losses, parallel depth or memory where relevant.
4. Compare against baselines with matching security, functionality, resource model and parameter regimes. Do not compare incomparable costs without caveats.
5. Give derivations for every asymptotic claim. For concrete estimates use sourced or measured costs, record hardware and versions, and separate estimates from measurements.
6. Return a comparison table and evidence; link substantial analyses to the construction or experiment record and flag unresolved cost assumptions.
