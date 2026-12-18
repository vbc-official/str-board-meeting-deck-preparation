#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="394"
SKILL_SLUG="str-board-meeting-deck-preparation"
REPO_URL="https://github.com/vbc-official/str-board-meeting-deck-preparation.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Quarterly Actuals vs Plan" "ARR, NRR, gross margin, burn, ending cash, and BvA variance vs AOP."
  printf '  - %s: %s\n' "Departmental Highlights" "Concise updates from Product/Eng, GTM/Sales, and People/Hiring."
  printf '  - %s: %s\n' "Top 2-3 Strategic Topics" "Specific decisions or debates needing board input (e.g., pricing, GTM shift, M&A, raise timing)."
  printf '  - %s: %s\n' "Governance & Admin Items" "Option grants, 409A updates, prior minutes approval, and closed session items."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 1-page Executive Board Pre-Read Memo"
  printf '%s\n' "2. [ ] Time-boxed 90-minute Board Meeting Agenda"
  printf '%s\n' "3. [ ] 10-12 slide Core Board Deck (KPI Scorecard, BvA, 2-3 Decision Deep Dives)"
  printf '%s\n' "4. [ ] Governance Consent & Post-Meeting Action Tracker"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Draft the 1-Page Executive Pre-Read Memo"
  printf '   - %s\n' "Summarize quarterly performance vs plan, cash runway, top 3 wins, top 3 challenges, and exact decisions requested."
  printf '   - %s\n' "Include an explicit 'What We Need From the Board Today' box at the top."
  printf '%s\n' "2. Build Standardized KPI & Financial Review Slides"
  printf '   - %s\n' "Present a 4-quarter trend table of ARR, Net New ARR, NRR, Gross Margin, Burn, and Runway vs AOP."
  printf '   - %s\n' "Add a concise 1-slide cash & headcount variance bridge explaining major deviations."
  printf '%s\n' "3. Design 2-3 Deep-Dive Decision Slides"
  printf '   - %s\n' "Frame each strategic topic with context, 2-3 concrete options, trade-offs, and management's recommendation."
  printf '   - %s\n' "Allocate 20-25 minutes per deep-dive topic on the meeting agenda."
  printf '%s\n' "4. Organize Functional Updates into Read-Only Appendix"
  printf '   - %s\n' "Move routine product release notes, sales pipeline lists, and org charts into the appendix for pre-reading."
  printf '   - %s\n' "Include formal consent resolutions (option grants, charter/budget approvals) in a quick 5-minute admin block."
  printf '%s\n' "5. Run Pre-Meeting 1:1s and Capture Action Items"
  printf '   - %s\n' "Brief key directors 1:1 before the meeting on any sensitive news or contentious votes so there are zero surprises."
  printf '   - %s\n' "Send written action items, owners, and deadlines within 24 hours after the meeting."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Pre-Read SLA: Distribute full board package >= 48 hours before meeting start."
  printf '  * %s\n' "Time Allocation: 10 min KPI/BvA review + 60 min Strategic Decisions + 15 min Governance/Closed Session."
  printf '  * %s\n' "Core Deck Size: 10-12 main slides + unlimited structured appendix."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
