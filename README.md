# Preparing Action-Oriented Board Decks and Pre-Read Memos (Chuẩn bị tài liệu họp Hội đồng quản trị (Board Deck) và bản đọc trước hiệu quả)

> **Category / Danh mục:** Startup, SaaS & Business Finance | **Repository:** `vbc-official/str-board-meeting-deck-preparation` | **License:** MIT

- **EN:** Prepares high-leverage board packages featuring a 48-hour pre-read memo, standardized KPI scorecard, and structured strategic discussion topics that keep meetings focused on decisions.
- **VI:** **Chuẩn bị tài liệu họp Hội đồng quản trị (Board Deck) và bản đọc trước hiệu quả** - Chuẩn bị bộ tài liệu họp Hội đồng quản trị chất lượng cao gồm bản ghi nhớ gửi trước 48 giờ, bảng KPI chuẩn hóa và các chủ đề thảo luận chiến lược giúp cuộc họp tập trung ra quyết định.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Preparing Action-Oriented Board Decks and Pre-Read Memos** (**Chuẩn bị tài liệu họp Hội đồng quản trị (Board Deck) và bản đọc trước hiệu quả**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Preparing for a quarterly Seed, Series A, or Series B board of directors meeting.
- Transforming 40-slide status-update marathons into focused 90-minute strategic working sessions.
- Onboarding new institutional board members or independent directors.

**Sample Prompts (EN / VI):**
- *"Use `str-board-meeting-deck-preparation` to execute Preparing Action-Oriented Board Decks and Pre-Read Memos for my current project."*
- *"Áp dụng skill `str-board-meeting-deck-preparation` (Chuẩn bị tài liệu họp Hội đồng quản trị (Board Deck) và bản đọc trước hiệu quả) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Preparing Action-Oriented Board Decks and Pre-Read Memos."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Send the complete deck and pre-read memo 48-72 hours in advance so meeting time is spent on debate, not reading slides.
- Dedicate 70%+ of live meeting time to 2-3 hard strategic decisions, risks, or bottlenecks.
- Report bad news early with a clear diagnosis and proposed fix so directors become problem-solvers.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Quarterly Actuals vs Plan** | ARR, NRR, gross margin, burn, ending cash, and BvA variance vs AOP. |
| **Departmental Highlights** | Concise updates from Product/Eng, GTM/Sales, and People/Hiring. |
| **Top 2-3 Strategic Topics** | Specific decisions or debates needing board input (e.g., pricing, GTM shift, M&A, raise timing). |
| **Governance & Admin Items** | Option grants, 409A updates, prior minutes approval, and closed session items. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Quarterly Actuals vs Plan": "<ARR, NRR, gross margin, burn, ending cash, and B>",
  "Departmental Highlights": "<Concise updates from Product/Eng, GTM/Sales, and>",
  "Top 2-3 Strategic Topics": "<Specific decisions or debates needing board inpu>",
  "Governance & Admin Items": "<Option grants, 409A updates, prior minutes appro>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Draft the 1-Page Executive Pre-Read Memo
  - Summarize quarterly performance vs plan, cash runway, top 3 wins, top 3 challenges, and exact decisions requested.
  - Include an explicit 'What We Need From the Board Today' box at the top.

### Step 2: Build Standardized KPI & Financial Review Slides
  - Present a 4-quarter trend table of ARR, Net New ARR, NRR, Gross Margin, Burn, and Runway vs AOP.
  - Add a concise 1-slide cash & headcount variance bridge explaining major deviations.

### Step 3: Design 2-3 Deep-Dive Decision Slides
  - Frame each strategic topic with context, 2-3 concrete options, trade-offs, and management's recommendation.
  - Allocate 20-25 minutes per deep-dive topic on the meeting agenda.

### Step 4: Organize Functional Updates into Read-Only Appendix
  - Move routine product release notes, sales pipeline lists, and org charts into the appendix for pre-reading.
  - Include formal consent resolutions (option grants, charter/budget approvals) in a quick 5-minute admin block.

### Step 5: Run Pre-Meeting 1:1s and Capture Action Items
  - Brief key directors 1:1 before the meeting on any sensitive news or contentious votes so there are zero surprises.
  - Send written action items, owners, and deadlines within 24 hours after the meeting.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Pre-Read SLA: Distribute full board package >= 48 hours before meeting start.
- Time Allocation: 10 min KPI/BvA review + 60 min Strategic Decisions + 15 min Governance/Closed Session.
- Core Deck Size: 10-12 main slides + unlimited structured appendix.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Sending the deck 2 hours before the meeting and spending 75 minutes reading slides aloud.
- [!] Sugarcoating missed targets or pipeline shortfalls until cash runs dangerously low.
- [!] Ending the meeting without clear recorded decisions or director follow-up owners.

### Verification Checklist
- [ ] 1-page Executive Board Pre-Read Memo
- [ ] Time-boxed 90-minute Board Meeting Agenda
- [ ] 10-12 slide Core Board Deck (KPI Scorecard, BvA, 2-3 Decision Deep Dives)
- [ ] Governance Consent & Post-Meeting Action Tracker

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/str-board-meeting-deck-preparation.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\str-board-meeting-deck-preparation` (Windows) or `~/.gemini/config/plugins/str-board-meeting-deck-preparation` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/str-board-meeting-deck-preparation/` into `.agents/skills/str-board-meeting-deck-preparation` or `.claude/skills/str-board-meeting-deck-preparation`.

### Repository Layout / Cấu trúc tệp
```text
str-board-meeting-deck-preparation/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/str-board-meeting-deck-preparation/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
