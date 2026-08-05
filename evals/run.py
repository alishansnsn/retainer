#!/usr/bin/env python3
"""Resolve and print the evaluation suite.

There is no official runner for skill evaluations, so this is ours. It
deliberately does not call a model. Scoring an evaluation is a judgement about
whether a transcript did what the expected behaviour describes, and that stays
with a human or with a judge model you pick. What this does is the tedious part:
find every evaluation, prove its fixtures exist, and lay it out so a run is
mechanical rather than fiddly.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SKILLS = ROOT.parent / "skills"


def load() -> list[dict]:
    """Read every evaluation file, flattened, with its source attached."""
    out: list[dict] = []
    for path in sorted((ROOT / "skills").glob("*.json")):
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except ValueError as error:
            print(f"error: {path.name} is not valid JSON: {error}", file=sys.stderr)
            continue
        skill = data.get("skill", path.stem)
        for index, ev in enumerate(data.get("evaluations", []), start=1):
            ev["_skill"] = skill
            ev["_id"] = f"{skill}/{index}"
            out.append(ev)
    return out


def check(evaluations: list[dict]) -> list[str]:
    """Problems that would make a run meaningless. Empty list means good to go."""
    problems: list[str] = []
    installed = {p.name for p in SKILLS.iterdir() if p.is_dir()} if SKILLS.is_dir() else set()
    for ev in evaluations:
        for named in ev.get("skills", []):
            if installed and named not in installed:
                problems.append(f"{ev['_id']}: names a skill that does not exist: {named}")
        for fixture in ev.get("files", []):
            # Fixtures may be written relative to the repo root or to evals/.
            if not (ROOT.parent / fixture).exists() and not (ROOT / fixture).exists():
                problems.append(f"{ev['_id']}: fixture not found: {fixture}")
        if len(ev.get("expected_behavior", [])) < 3:
            problems.append(f"{ev['_id']}: fewer than three expected behaviours")
    return problems


def render_text(evaluations: list[dict]) -> None:
    for ev in evaluations:
        print(f"\n{'=' * 70}\n{ev['_id']}\n{'=' * 70}")
        print(f"\nquery:\n  {ev['query']}")
        if ev.get("files"):
            print(f"\nfixtures:\n  " + "\n  ".join(ev["files"]))
        print("\nexpected behaviour:")
        for i, b in enumerate(ev["expected_behavior"], start=1):
            print(f"  {i}. {b}")


def render_markdown(evaluations: list[dict]) -> None:
    """A checklist to fill in during a run."""
    print("# Evaluation run\n")
    print("Model: ______________    Date: ______________\n")
    current = None
    for ev in evaluations:
        if ev["_skill"] != current:
            current = ev["_skill"]
            print(f"\n## {current}\n")
        print(f"**{ev['_id']}** - {ev['query']}\n")
        for b in ev["expected_behavior"]:
            print(f"- [ ] {b}")
        print()


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="run.py",
        description="Resolve the evaluation suite. Does not call a model.",
    )
    parser.add_argument("--skill", help="only this skill")
    parser.add_argument(
        "--format", choices=["text", "md", "json"], default="text",
        help="text to read, md for a run checklist, json to pipe elsewhere",
    )
    parser.add_argument(
        "--check", action="store_true",
        help="validate the suite and exit without printing it",
    )
    args = parser.parse_args(argv)

    evaluations = load()
    if args.skill:
        evaluations = [e for e in evaluations if e["_skill"] == args.skill]
        if not evaluations:
            print(f"error: no evaluations for skill {args.skill!r}", file=sys.stderr)
            return 1

    problems = check(evaluations)
    if problems:
        print(f"{len(problems)} problem(s):", file=sys.stderr)
        for p in problems:
            print(f"  {p}", file=sys.stderr)
        if args.check:
            return 1

    if args.check:
        skills = len({e["_skill"] for e in evaluations})
        print(f"{len(evaluations)} evaluations across {skills} skills, no problems found")
        return 0

    if args.format == "json":
        json.dump(evaluations, sys.stdout, indent=2)
        sys.stdout.write("\n")
    elif args.format == "md":
        render_markdown(evaluations)
    else:
        render_text(evaluations)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
