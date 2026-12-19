# CJN Alumni Operations Manual

Print-ready, **26-page landscape A4** Operations Manual for the Alumni module of **Continuous Job Network (CJN)** (`cjnnow.com`), built in clean HTML + CSS and exported to PDF via headless Chromium.

**Version:** `Version 4.0 (landscape) · October 2026`

## Contents

- **Page 1:** Cover page
- **Page 2:** Contents (two-column overview with exact page references)
- **Part 1 · For the College / TPO (School-Admin side)** — Pages 3–11 (`A1`–`A7`)
  - A1. Managing alumni — overview & menu map
  - A2. The alumni roster (`Manage → Alumni`)
  - A3. Alumni events (`Manage → Alumni Events`)
  - A4. Requests to alumni (`TPO Office → Requests to Alumni` + alumni portal feed)
  - A5. Choosing request types (`TPO Office → Alumni Request Types`)
  - A6. Mentoring & mock interviews (`TPO Office → Mentoring & Mock Interviews`, read-only)
  - A7. Alumni referrals (`TPO Office → Alumni Referrals`, read-only)
- **Part 2 · The Alumni Portal** — Pages 12–26 (`§1`–`§16`)
  - Divider, Getting Started (`§1`–`§3`), You (`§4`–`§6`), Connect (`§7`–`§9`), Give back (`§10`–`§13`), System (`§14`), Workflow (`§15`), Support (`§16`)

## Files

| Path | Description |
|---|---|
| `index.html` | Complete 26-page semantic HTML manual |
| `styles.css` | Landscape A4 print stylesheet and design system |
| `assets/` | Lossless CJN logo and 19 product screenshots |
| `CJN_Alumni_Operations_Manual_v4.0.pdf` | Exported print-ready 26-page landscape A4 PDF |
| `build-pdf.ps1` | Windows PowerShell script to regenerate the PDF using Chrome/Edge |

## Key Fixes Over Earlier Draft

- Standardized **version & date** (`Version 4.0 (landscape) · October 2026`) across the cover and every inner page footer.
- Consistent **running header and footer** on all 25 inner pages (`CJN · ALUMNI OPERATIONS MANUAL` + `Page X of 26`).
- Eliminated split headings/screenshots so **every section stays intact** on a dedicated landscape page.
- Marked open/coming-soon items explicitly with `[CONFIRM]` (`§7` Directory screenshot in loading state; `§14` password change & notification preferences).
- Bi-directional cross-references between Part 1 and Part 2 (`A3 ↔ §11`, `A4 ↔ §3`, `A6 ↔ §9`, `A7 ↔ §10`).

## Rebuild the PDF

On Windows with Google Chrome or Microsoft Edge installed:

```powershell
.\build-pdf.ps1
```

Or open `index.html` in Chrome/Edge and print to PDF with:
- **Paper size:** A4
- **Orientation:** Landscape
- **Margins:** None
- **Background graphics:** Enabled
