#!/usr/bin/env python3
"""Python runner and input validator for pmg-release-notes-changelog-craft."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "274",
  "slug": "pmg-release-notes-changelog-craft",
  "title": "Writing User-Facing Release Notes and Clear Developer Changelogs",
  "description": "Transforms raw engineering pull requests and Jira tickets into crisp, benefit-led user release notes and SemVer-compliant developer changelogs with clear breaking-change migration steps.",
  "category": "Product Management & Agile",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Merged PRs / Shipped Tickets",
      "detail": "List of completed features, improvements, bug fixes, and breaking changes for the release."
    },
    {
      "field": "Target Audience",
      "detail": "End-users/business buyers, developers/integrators, or both (requiring dual outputs)."
    },
    {
      "field": "Version & Plan Availability",
      "detail": "Release version (SemVer if applicable), release date, and which pricing tiers or regions receive it."
    },
    {
      "field": "Supporting Assets",
      "detail": "Links to updated docs, API references, screenshots, or short GIFs/videos."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Filter and Group Raw Changes",
      "actions": [
        "Exclude internal-only refactors, test tweaks, and behind-the-scenes infra chores that have zero user-visible impact.",
        "Group remaining items by customer workflow or standard changelog categories (Breaking, Added, Improved, Fixed, Deprecated)."
      ]
    },
    {
      "stepTitle": "Translate Technical Jargon into User Benefits",
      "actions": [
        "Rewrite engineering titles into active, outcome-first copy (e.g., 'Export filtered reports 3x faster with async CSV downloads').",
        "Explicitly tag plan/tier availability (e.g., `[Pro & Enterprise]`) and link to the exact help doc."
      ]
    },
    {
      "stepTitle": "Call Out Breaking Changes and Migrations First",
      "actions": [
        "For developer releases, place a dedicated 'Breaking Changes & Migration Guide' block at the very top.",
        "Provide before-and-after code snippets and exact deprecation/removal dates."
      ]
    },
    {
      "stepTitle": "Verify Accuracy Against Production",
      "actions": [
        "Confirm every documented feature flag is actually enabled in production before publishing.",
        "Have an engineer or QA verify any CLI commands, endpoint paths, or payload examples in the changelog."
      ]
    },
    {
      "stepTitle": "Publish and Cross-Link",
      "actions": [
        "Publish to the public changelog/release page, in-app 'What's New' feed, and internal `#product-releases` Slack channel.",
        "Archive release notes by date/version for easy searchability."
      ]
    }
  ],
  "rules": [
    "User Note Formula: `[Headline: Actionable Benefit] + [1-2 sentences on Who/Why] + [Availability Tag] + [Doc Link]`.",
    "Keep-a-Changelog Standard: Developer changelogs use `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security` with ISO dates (`YYYY-MM-DD`).",
    "Zero Internal Leak Rule: Never expose internal codenames, Jira ticket IDs (unless public), or stack traces in customer release notes.",
    "Honest Bug Framing: Acknowledge user-facing bug fixes plainly ('Fixed an issue where CSV exports timed out over 10k rows') without defensive excuses."
  ],
  "pitfalls": [
    "Dumping raw git commit messages ('fix typo', 'wip', 'bump deps') directly into customer-facing notes.",
    "Burying a breaking API change in line 42 of a changelog without a migration snippet.",
    "Publishing release notes for a feature that is still gated behind an internal-only flag, flooding Support with 'Where is it?' tickets.",
    "Overusing hype adjectives ('Revolutionary!', 'Blazingly fast!') for minor UI tweaks."
  ],
  "checklist": [
    "Benefit-led user release notes grouped by theme with tier tags and doc links.",
    "SemVer / Keep-a-Changelog formatted developer changelog (if applicable) with top-level Breaking Changes block.",
    "Internal GTM/Support summary noting any workflow changes or known caveats.",
    "Pre-publish verification confirming all listed items are live in production."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
