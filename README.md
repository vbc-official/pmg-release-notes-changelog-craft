# Writing User-Facing Release Notes and Clear Developer Changelogs (Viết Release Notes hướng người dùng và Changelog chuẩn cho lập trình viên)

> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-release-notes-changelog-craft` | **License:** MIT

- **EN:** Transforms raw engineering pull requests and Jira tickets into crisp, benefit-led user release notes and SemVer-compliant developer changelogs with clear breaking-change migration steps.
- **VI:** **Viết Release Notes hướng người dùng và Changelog chuẩn cho lập trình viên** - Chuyển đổi danh sách Pull Request và Jira ticket thô thành ghi chú phát hành nhấn mạnh lợi ích cho người dùng cuối và changelog chuẩn SemVer kèm hướng dẫn nâng cấp khi có thay đổi phá vỡ tương thích.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Writing User-Facing Release Notes and Clear Developer Changelogs** (**Viết Release Notes hướng người dùng và Changelog chuẩn cho lập trình viên**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Publishing weekly or monthly product release notes for customers and internal GTM teams.
- Writing developer-facing SDK, CLI, or API changelogs following Keep a Changelog and SemVer standards.
- Translating technical PR titles ('Refactor auth middleware v3') into customer-meaningful value statements.
- Communicating breaking changes or security patches without causing panic or confusion.

**Sample Prompts (EN / VI):**
- *"Use `pmg-release-notes-changelog-craft` to execute Writing User-Facing Release Notes and Clear Developer Changelogs for my current project."*
- *"Áp dụng skill `pmg-release-notes-changelog-craft` (Viết Release Notes hướng người dùng và Changelog chuẩn cho lập trình viên) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Writing User-Facing Release Notes and Clear Developer Changelogs."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Write for the reader, not the git log: lead with what the user can now do or what pain is gone.
- Separate User Release Notes (benefit-led, visual, scannable) from Developer Changelogs (exact versions, breaking changes, migration snippets).
- Never hide breaking changes inside a bullet list of minor tweaks; highlight them at the top with exact migration steps.
- Maintain a consistent cadence and categorization (Added, Changed, Fixed, Deprecated, Security).

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Merged PRs / Shipped Tickets** | List of completed features, improvements, bug fixes, and breaking changes for the release. |
| **Target Audience** | End-users/business buyers, developers/integrators, or both (requiring dual outputs). |
| **Version & Plan Availability** | Release version (SemVer if applicable), release date, and which pricing tiers or regions receive it. |
| **Supporting Assets** | Links to updated docs, API references, screenshots, or short GIFs/videos. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Merged PRs / Shipped Tickets": "<List of completed features, improvements, bug fi>",
  "Target Audience": "<End-users/business buyers, developers/integrator>",
  "Version & Plan Availability": "<Release version (SemVer if applicable), release >",
  "Supporting Assets": "<Links to updated docs, API references, screensho>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Filter and Group Raw Changes
  - Exclude internal-only refactors, test tweaks, and behind-the-scenes infra chores that have zero user-visible impact.
  - Group remaining items by customer workflow or standard changelog categories (Breaking, Added, Improved, Fixed, Deprecated).

### Step 2: Translate Technical Jargon into User Benefits
  - Rewrite engineering titles into active, outcome-first copy (e.g., 'Export filtered reports 3x faster with async CSV downloads').
  - Explicitly tag plan/tier availability (e.g., `[Pro & Enterprise]`) and link to the exact help doc.

### Step 3: Call Out Breaking Changes and Migrations First
  - For developer releases, place a dedicated 'Breaking Changes & Migration Guide' block at the very top.
  - Provide before-and-after code snippets and exact deprecation/removal dates.

### Step 4: Verify Accuracy Against Production
  - Confirm every documented feature flag is actually enabled in production before publishing.
  - Have an engineer or QA verify any CLI commands, endpoint paths, or payload examples in the changelog.

### Step 5: Publish and Cross-Link
  - Publish to the public changelog/release page, in-app 'What's New' feed, and internal `#product-releases` Slack channel.
  - Archive release notes by date/version for easy searchability.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- User Note Formula: `[Headline: Actionable Benefit] + [1-2 sentences on Who/Why] + [Availability Tag] + [Doc Link]`.
- Keep-a-Changelog Standard: Developer changelogs use `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security` with ISO dates (`YYYY-MM-DD`).
- Zero Internal Leak Rule: Never expose internal codenames, Jira ticket IDs (unless public), or stack traces in customer release notes.
- Honest Bug Framing: Acknowledge user-facing bug fixes plainly ('Fixed an issue where CSV exports timed out over 10k rows') without defensive excuses.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Dumping raw git commit messages ('fix typo', 'wip', 'bump deps') directly into customer-facing notes.
- [!] Burying a breaking API change in line 42 of a changelog without a migration snippet.
- [!] Publishing release notes for a feature that is still gated behind an internal-only flag, flooding Support with 'Where is it?' tickets.
- [!] Overusing hype adjectives ('Revolutionary!', 'Blazingly fast!') for minor UI tweaks.

### Verification Checklist
- [ ] Benefit-led user release notes grouped by theme with tier tags and doc links.
- [ ] SemVer / Keep-a-Changelog formatted developer changelog (if applicable) with top-level Breaking Changes block.
- [ ] Internal GTM/Support summary noting any workflow changes or known caveats.
- [ ] Pre-publish verification confirming all listed items are live in production.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pmg-release-notes-changelog-craft.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pmg-release-notes-changelog-craft` (Windows) or `~/.gemini/config/plugins/pmg-release-notes-changelog-craft` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pmg-release-notes-changelog-craft/` into `.agents/skills/pmg-release-notes-changelog-craft` or `.claude/skills/pmg-release-notes-changelog-craft`.

### Repository Layout / Cấu trúc tệp
```text
pmg-release-notes-changelog-craft/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pmg-release-notes-changelog-craft/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
