---
name: pmg-release-notes-changelog-craft
description: >-
  Use when: Publishing weekly or monthly product release notes for customers and internal GTM teams. Transforms raw engineering pull requests and Jira tickets into crisp, benefit-led user release notes and SemVer-compliant developer changelogs with clear breaking-change migration steps. Produces: Benefit-led user release notes grouped by theme with tier tags and doc links. | Kích hoạt khi cần: Viết Release Notes hướng người dùng và Changelog chuẩn cho lập trình viên - Chuyển đổi danh sách Pull Request và Jira ticket thô thành ghi chú phát hành nhấn mạnh lợi ích cho người dùng cuối và changelog chuẩn SemVer kèm hướng dẫn nâng cấp khi có thay đổi phá vỡ tương thích..
---

# Writing User-Facing Release Notes and Clear Developer Changelogs (Viết Release Notes hướng người dùng và Changelog chuẩn cho lập trình viên)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Product Management & Agile | **Repository:** `vbc-official/pmg-release-notes-changelog-craft`
> **VI Summary:** Chuyển đổi danh sách Pull Request và Jira ticket thô thành ghi chú phát hành nhấn mạnh lợi ích cho người dùng cuối và changelog chuẩn SemVer kèm hướng dẫn nâng cấp khi có thay đổi phá vỡ tương thích.

## 1. When to Use / Khi nào kích hoạt
- Publishing weekly or monthly product release notes for customers and internal GTM teams.
- Writing developer-facing SDK, CLI, or API changelogs following Keep a Changelog and SemVer standards.
- Translating technical PR titles ('Refactor auth middleware v3') into customer-meaningful value statements.
- Communicating breaking changes or security patches without causing panic or confusion.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Write for the reader, not the git log: lead with what the user can now do or what pain is gone.
- Separate User Release Notes (benefit-led, visual, scannable) from Developer Changelogs (exact versions, breaking changes, migration snippets).
- Never hide breaking changes inside a bullet list of minor tweaks; highlight them at the top with exact migration steps.
- Maintain a consistent cadence and categorization (Added, Changed, Fixed, Deprecated, Security).

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Merged PRs / Shipped Tickets** | List of completed features, improvements, bug fixes, and breaking changes for the release. |
| **Target Audience** | End-users/business buyers, developers/integrators, or both (requiring dual outputs). |
| **Version & Plan Availability** | Release version (SemVer if applicable), release date, and which pricing tiers or regions receive it. |
| **Supporting Assets** | Links to updated docs, API references, screenshots, or short GIFs/videos. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- User Note Formula: `[Headline: Actionable Benefit] + [1-2 sentences on Who/Why] + [Availability Tag] + [Doc Link]`.
- Keep-a-Changelog Standard: Developer changelogs use `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security` with ISO dates (`YYYY-MM-DD`).
- Zero Internal Leak Rule: Never expose internal codenames, Jira ticket IDs (unless public), or stack traces in customer release notes.
- Honest Bug Framing: Acknowledge user-facing bug fixes plainly ('Fixed an issue where CSV exports timed out over 10k rows') without defensive excuses.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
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
