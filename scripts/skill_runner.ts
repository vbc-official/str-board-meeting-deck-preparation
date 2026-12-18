import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
