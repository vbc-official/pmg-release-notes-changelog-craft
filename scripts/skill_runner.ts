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
