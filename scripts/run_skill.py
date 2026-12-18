#!/usr/bin/env python3
"""Python runner and input validator for str-board-meeting-deck-preparation."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "394",
  "slug": "str-board-meeting-deck-preparation",
  "title": "Preparing Action-Oriented Board Decks and Pre-Read Memos",
  "description": "Prepares high-leverage board packages featuring a 48-hour pre-read memo, standardized KPI scorecard, and structured strategic discussion topics that keep meetings focused on decisions.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Quarterly Actuals vs Plan",
      "detail": "ARR, NRR, gross margin, burn, ending cash, and BvA variance vs AOP."
    },
    {
      "field": "Departmental Highlights",
      "detail": "Concise updates from Product/Eng, GTM/Sales, and People/Hiring."
    },
    {
      "field": "Top 2-3 Strategic Topics",
      "detail": "Specific decisions or debates needing board input (e.g., pricing, GTM shift, M&A, raise timing)."
    },
    {
      "field": "Governance & Admin Items",
      "detail": "Option grants, 409A updates, prior minutes approval, and closed session items."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Draft the 1-Page Executive Pre-Read Memo",
      "actions": [
        "Summarize quarterly performance vs plan, cash runway, top 3 wins, top 3 challenges, and exact decisions requested.",
        "Include an explicit 'What We Need From the Board Today' box at the top."
      ]
    },
    {
      "stepTitle": "Build Standardized KPI & Financial Review Slides",
      "actions": [
        "Present a 4-quarter trend table of ARR, Net New ARR, NRR, Gross Margin, Burn, and Runway vs AOP.",
        "Add a concise 1-slide cash & headcount variance bridge explaining major deviations."
      ]
    },
    {
      "stepTitle": "Design 2-3 Deep-Dive Decision Slides",
      "actions": [
        "Frame each strategic topic with context, 2-3 concrete options, trade-offs, and management's recommendation.",
        "Allocate 20-25 minutes per deep-dive topic on the meeting agenda."
      ]
    },
    {
      "stepTitle": "Organize Functional Updates into Read-Only Appendix",
      "actions": [
        "Move routine product release notes, sales pipeline lists, and org charts into the appendix for pre-reading.",
        "Include formal consent resolutions (option grants, charter/budget approvals) in a quick 5-minute admin block."
      ]
    },
    {
      "stepTitle": "Run Pre-Meeting 1:1s and Capture Action Items",
      "actions": [
        "Brief key directors 1:1 before the meeting on any sensitive news or contentious votes so there are zero surprises.",
        "Send written action items, owners, and deadlines within 24 hours after the meeting."
      ]
    }
  ],
  "rules": [
    "Pre-Read SLA: Distribute full board package >= 48 hours before meeting start.",
    "Time Allocation: 10 min KPI/BvA review + 60 min Strategic Decisions + 15 min Governance/Closed Session.",
    "Core Deck Size: 10-12 main slides + unlimited structured appendix."
  ],
  "pitfalls": [
    "Sending the deck 2 hours before the meeting and spending 75 minutes reading slides aloud.",
    "Sugarcoating missed targets or pipeline shortfalls until cash runs dangerously low.",
    "Ending the meeting without clear recorded decisions or director follow-up owners."
  ],
  "checklist": [
    "1-page Executive Board Pre-Read Memo",
    "Time-boxed 90-minute Board Meeting Agenda",
    "10-12 slide Core Board Deck (KPI Scorecard, BvA, 2-3 Decision Deep Dives)",
    "Governance Consent & Post-Meeting Action Tracker"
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
