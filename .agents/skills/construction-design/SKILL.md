---
name: construction-design
description: "Design or adapt a theoretical cryptographic construction, protocol, quantum functionality or primitive under specified security and efficiency constraints."
---

# Construction Design

Follow the project instructions in `AGENTS.md` and preserve the project security model.

1. Restate the functionality, threat model, allowed setup, assumptions and desired bounds. Treat ambiguity as a conditional branch rather than quietly selecting a stronger assumption.
2. Identify verified building blocks and record the guarantees actually provided. Explore genuinely different approaches if warranted.
3. Specify algorithms, state, messages, randomness, aborts and outputs. For quantum systems specify registers, channels and handling of entangled inputs.
4. Derive correctness and list exact security proof obligations, including repeated or concurrent use when required. Give candidate proof strategies and explicit unresolved steps. Examine composability only if the objective requires it.
5. Derive separate setup and online costs. Check boundary cases and known attacks before making a claim.
6. Store a candidate in `constructions/` using the template. Link proof, review and failure IDs. Return a candidate, not a claimed secure protocol, unless the evidence supports the claim.
