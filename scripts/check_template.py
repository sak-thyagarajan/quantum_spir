#!/usr/bin/env python3
"""Validate template layout and basic Codex skill metadata without dependencies."""
from pathlib import Path
import sys

root = Path(__file__).resolve().parents[1]
required = ["README.md", "AGENTS.md", "OBJECTIVE.md", "NOTATION.md", "PROGRESS.md", "FAILURES.md", "OPEN_PROBLEMS.md", ".gitignore", "literature/INDEX.md", "literature/NOTE_TEMPLATE.md", "constructions/CONSTRUCTION_TEMPLATE.md", "proofs/PROOF_TEMPLATE.md", "experiments/EXPERIMENT_TEMPLATE.md", "reviews/REVIEW_TEMPLATE.md", "draft/README.md", "scripts/publish_template.sh", "scripts/install_global_skills.sh"]
skills = ["literature-analysis", "construction-design", "proof-development", "proof-review", "adversarial-analysis", "impossibility-analysis", "complexity-analysis", "novelty-assessment", "research-cycle"]
errors = []
for path in required:
    p = root / path
    if not p.is_file() or not p.stat().st_size:
        errors.append(f"Missing or empty: {path}")
for name in skills:
    p = root / ".agents" / "skills" / name / "SKILL.md"
    if not p.is_file():
        errors.append(f"Missing skill: {name}")
        continue
    lines = p.read_text(encoding="utf-8").splitlines()
    if len(lines) < 5 or lines[0] != "---" or lines[1] != f"name: {name}" or not lines[2].startswith('description: "') or lines[3] != "---":
        errors.append(f"Invalid skill metadata: {name}")
    elif len(lines[2]) <= len('description: ""'):
        errors.append(f"Empty description: {name}")
if errors:
    print("\n".join(errors), file=sys.stderr)
    raise SystemExit(1)
print(f"PASS: {len(required)} required files and {len(skills)} skills. Structure only, not mathematical validation.")
