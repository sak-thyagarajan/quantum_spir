# Theoretical cryptography research harness

A reusable repository template for human supervised research with Codex. It supports quantum cryptography, post quantum cryptography, game theory, distributed cryptography, complexity and classical cryptographic protocol design. It does not run an autonomous agent, prove theorems automatically or include any unpublished research.

## Setup from GitHub

This repository has been populated directly through the GitHub connection. GitHub CLI and Homebrew are not needed.

1. In the generic repository, open Settings > General and enable Template repository.
2. For each independent research project, select Use this template, choose the approved owner and explicitly select Private.
3. Clone or download the project repository. Open its folder in Codex. Alternatively use a Codex environment with access to that repository.
4. Fill OBJECTIVE.md, NOTATION.md, and OPEN_PROBLEMS.md. Add authorised papers or references to literature/. Update PROGRESS.md with existing results.

A private template cannot confer university approval to store research on GitHub or process it with Codex.

## First research prompt

> Read AGENTS.md, OBJECTIVE.md, NOTATION.md, PROGRESS.md, FAILURES.md, OPEN_PROBLEMS.md and literature/INDEX.md. Use $research-cycle to identify the most valuable next research question. Produce a bounded research plan, identify missing evidence and stop before asserting a new result or changing the research objective.

Codex reads AGENTS.md and discovers repository skills in .agents/skills/. Restart the session if changes are not picked up.

Individual tasks can explicitly invoke $literature-analysis, $construction-design, $proof-development, $proof-review, $adversarial-analysis, $impossibility-analysis, $complexity-analysis, or $novelty-assessment.

For independent review, open a fresh Codex session and provide the exact statement, construction, assumptions and necessary primary references. Ask for $proof-review or $adversarial-analysis without the proposing agent's evaluation. A second model may help, but a separate session is not a proof checker.

## Project records

* OBJECTIVE.md, NOTATION.md: scope and shared definitions.
* PROGRESS.md, FAILURES.md, OPEN_PROBLEMS.md: durable research memory.
* literature/: verified bibliography, source notes and permitted local copies.
* constructions/, proofs/, experiments/: candidate records and reproducible evidence.
* draft/: manuscript material. Move only appropriately labelled claims here.
* reviews/: independent criticism and resolution records.
* .agents/skills/: reusable workflows.

## Sharing and updating

The default is repository local skills so collaborators use the same version. GitHub templates create independent copies, not an ongoing link. Review and copy updated skills into older projects, preserving local modifications. For unrelated repositories, scripts/install_global_skills.sh copies missing skills to ~/.agents/skills/ without overwriting existing skills. Avoid duplicate local and global skills.

## Confidentiality and reliability

Keep unpublished work in a university approved environment. Private visibility does not imply permission for external model processing. Do not commit secrets, peer review material or restricted papers. PDFs are ignored by default. Cite original sources and versions. Do not enable unsupervised publishing or external uploads. Review changes before committing results. The harness is a structured workflow, not a guarantee of correct or novel results.

## Validation and documentation

Run python3 scripts/check_template.py to check the layout. This verifies structure, not mathematical reliability. See https://developers.openai.com/codex/skills/ and https://developers.openai.com/codex/guides/agents-md/.

The optional scripts/publish_template.sh is only for creating a new generic template from a local archive. It is not needed for this existing GitHub repository.
