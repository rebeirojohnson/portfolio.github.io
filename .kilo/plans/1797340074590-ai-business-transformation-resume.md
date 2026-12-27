# AI Business Transformation Resume Plan

## Goal
Create a separate, ATS-focused resume for the Dubai **AI Business Transformation & Automation Specialist** vacancy, using the existing Business Process Automation & AI Architect resume as the structural base while preserving all other variants.

## Verified Positioning
- Nearly four years across business-process automation, AI delivery, system integration, reporting, CRM/ERP workflows, and production support.
- Early engineering hire and team lead for 3–5 interns/junior developers: task assignment, code review, mentoring, priorities, and deadlines.
- Regular requirements and rollout collaboration with managers and operations staff.
- Python and n8n courier automation supporting 50+ daily shipments and eliminating approximately 10 staff-hours of manual work daily.
- Custom React dashboards, charts, operational reports, job-status interfaces, and automated report/workbook delivery for approximately 2,000 students daily.
- AI candidate screening/data filtering built with Python, an LLM API, and spreadsheet automation for 10 roles.
- Internal attendance-capture and reporting/dashboard pilot.
- Production AI evaluation platform for a 5,000-student programme, including an 11-stage OCR/OMR and LLM workflow with validation, retries, fallback, recovery, and reporting.
- Microsoft 365, messaging, courier, storage, document, and CRM/ERP integrations through authenticated APIs.
- Operations-user training and workflow documentation for multiple systems.

## Accuracy Constraints
Do not claim experience with:
- Zoho One, Zoho CRM/Creator/Analytics/Books/People/Flow, or Deluge.
- WhatsApp Business API or chatbot development; only generic messaging APIs are verified.
- Power BI, Make, Zapier, or Google Workspace.
- Finance/accounting, marketing analytics, property/facility management, branch management, or call-centre automation.
- A production attendance system; describe it explicitly as an internal pilot.

## Implementation
1. Create `resumes/Johnson_Rebeiro_AI_Business_Transformation_Automation_Specialist_Resume.tex` as a new variant based on `Johnson_Rebeiro_Business_Process_Automation_AI_Architect_Resume.tex`.
2. Use the exact target title `AI Business Transformation & Automation Specialist`.
3. Rewrite the summary around cross-department process discovery, management reporting, hands-on AI, workflow automation, system integration, user adoption, and measurable business outcomes.
4. Reorganize skills into four evidence-backed groups:
   - Business transformation and process improvement.
   - AI, LLMs, document intelligence, and n8n automation.
   - Dashboards, reporting, Python, React, PostgreSQL, and spreadsheet automation.
   - APIs, Microsoft 365, authentication, access control, error handling, testing, and monitoring.
5. Prioritize experience bullets in this order:
   - Manager/operations requirements discovery and cross-team process mapping.
   - Team leadership for 3–5 junior contributors.
   - Executive-style dashboards, automated reports, and operational visibility.
   - AI recruitment filtering across 10 roles and the attendance/reporting pilot.
   - Courier automation with the 50+ daily shipment and 10 staff-hours-daily results.
   - Production AI/document platform and its scale/reliability controls.
   - Microsoft 365 and third-party API integrations.
   - CRM/ERP and document-management workflows.
   - User training, documentation, rollout, monitoring, and iterative improvement.
6. Use projects to demonstrate practical breadth without inventing domain experience:
   - Management Reporting & Operational Dashboards.
   - AI Recruitment Screening & HR Automation, clearly labeling attendance as a pilot.
   - Production AI Document Processing Platform.
   - Cross-System Business Automation & Integrations.
7. Add the new source to `resumes/build.ps1` without altering unrelated existing entries.

## Validation
1. Compile the new source with XeLaTeX/latexmk and retain its PDF.
2. Confirm the output is exactly two A4 pages with no overfull boxes or fatal warnings.
3. Extract text with `pdftotext -layout` and verify ATS-readable section order, metrics, URLs, and no broken wording.
4. Confirm Aptos fonts are embedded and Unicode-mapped with `pdffonts`.
5. Visually inspect both pages for clipping, spacing, heading balance, and readable density.
6. Search the new source for unsupported keywords and claims, especially Zoho, WhatsApp, Power BI, Make, Zapier, Google Workspace, finance, marketing, property, and production attendance.