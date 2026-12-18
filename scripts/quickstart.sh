#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="274"
SKILL_SLUG="pmg-release-notes-changelog-craft"
REPO_URL="https://github.com/vbc-official/pmg-release-notes-changelog-craft.git"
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
  printf '  - %s: %s\n' "Merged PRs / Shipped Tickets" "List of completed features, improvements, bug fixes, and breaking changes for the release."
  printf '  - %s: %s\n' "Target Audience" "End-users/business buyers, developers/integrators, or both (requiring dual outputs)."
  printf '  - %s: %s\n' "Version & Plan Availability" "Release version (SemVer if applicable), release date, and which pricing tiers or regions receive it."
  printf '  - %s: %s\n' "Supporting Assets" "Links to updated docs, API references, screenshots, or short GIFs/videos."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Benefit-led user release notes grouped by theme with tier tags and doc links."
  printf '%s\n' "2. [ ] SemVer / Keep-a-Changelog formatted developer changelog (if applicable) with top-level Breaking Changes block."
  printf '%s\n' "3. [ ] Internal GTM/Support summary noting any workflow changes or known caveats."
  printf '%s\n' "4. [ ] Pre-publish verification confirming all listed items are live in production."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Filter and Group Raw Changes"
  printf '   - %s\n' "Exclude internal-only refactors, test tweaks, and behind-the-scenes infra chores that have zero user-visible impact."
  printf '   - %s\n' "Group remaining items by customer workflow or standard changelog categories (Breaking, Added, Improved, Fixed, Deprecated)."
  printf '%s\n' "2. Translate Technical Jargon into User Benefits"
  printf '   - %s\n' "Rewrite engineering titles into active, outcome-first copy (e.g., 'Export filtered reports 3x faster with async CSV downloads')."
  printf '   - %s\n' "Explicitly tag plan/tier availability (e.g., `[Pro & Enterprise]`) and link to the exact help doc."
  printf '%s\n' "3. Call Out Breaking Changes and Migrations First"
  printf '   - %s\n' "For developer releases, place a dedicated 'Breaking Changes & Migration Guide' block at the very top."
  printf '   - %s\n' "Provide before-and-after code snippets and exact deprecation/removal dates."
  printf '%s\n' "4. Verify Accuracy Against Production"
  printf '   - %s\n' "Confirm every documented feature flag is actually enabled in production before publishing."
  printf '   - %s\n' "Have an engineer or QA verify any CLI commands, endpoint paths, or payload examples in the changelog."
  printf '%s\n' "5. Publish and Cross-Link"
  printf '   - %s\n' "Publish to the public changelog/release page, in-app 'What's New' feed, and internal `#product-releases` Slack channel."
  printf '   - %s\n' "Archive release notes by date/version for easy searchability."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "User Note Formula: `[Headline: Actionable Benefit] + [1-2 sentences on Who/Why] + [Availability Tag] + [Doc Link]`."
  printf '  * %s\n' "Keep-a-Changelog Standard: Developer changelogs use `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security` with ISO dates (`YYYY-MM-DD`)."
  printf '  * %s\n' "Zero Internal Leak Rule: Never expose internal codenames, Jira ticket IDs (unless public), or stack traces in customer release notes."
  printf '  * %s\n' "Honest Bug Framing: Acknowledge user-facing bug fixes plainly ('Fixed an issue where CSV exports timed out over 10k rows') without defensive excuses."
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
