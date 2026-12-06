---
name: proof-review
description: "Independently criticise a theorem, security proof, reduction or mathematical argument; locate exact gaps, incorrect steps and hidden assumptions."
---

# Proof Review

Follow the project instructions in `AGENTS.md` and preserve the project security model.

1. Obtain the exact theorem and revision of the proof, and relevant definitions and source papers. Do not rely on prior favourable evaluations.
2. Reconstruct the argument independently. Verify each cited lemma, quantifier and parameter condition against the original where possible.
3. Check simulation, distributions, conditioning, independence, oracle access, reduction direction, advantage, runtime, quantum reference systems and the permitted deviation model where applicable.
4. Search for a counterexample to suspicious steps and distinguish a proof gap from a counterexample to the theorem. If a repair strengthens assumptions, state that it changes the theorem.
5. Record findings by severity, location, reason, evidence, proposed repair and unresolved obligations using `reviews/REVIEW_TEMPLATE.md`.
6. Report only the scope actually reviewed. A model review is not formal verification or human approval.
