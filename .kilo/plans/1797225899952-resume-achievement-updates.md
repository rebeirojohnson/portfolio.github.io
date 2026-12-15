# Resume Achievement Updates Plan

## Goal
Update all seven current role-specific resumes with the newly verified achievements while preserving the Aptos template, ATS-readable structure, current filename convention, and two-page limit.

## Authoritative Facts and Wording Decisions
- Replace `5--15 staff-hours weekly` with approximately **10 staff-hours of manual work eliminated daily**.
- Replace the 61-document classroom example with **automated report and remedial-workbook generation for approximately 2,000 students daily**. Retain the supported `10x faster` result in the Python resume.
- State that Johnson gathered requirements across teams, planned the overall architecture, and delegated work across frontend, backend, and database teams.
- Describe a **finalized 11-stage automated evaluation pipeline** covering intake, image processing, evaluation, and output/recovery stages.
- State direct implementation of OCR and OMR engines and their pipeline integration, barcode identification, and image compression reducing file size by approximately 60%.
- Use **150 GB** for the zero-downtime PostgreSQL migration. Keep broader storage/backup capacity ranges only where they describe the overall estate rather than the migration.
- Mask `lb_tech_handler` and its version as a **company-private Python package used across 10+ internal repositories by 6+ teams**. Remove PyPI/publication wording.
- Add concrete **internal CRM/ERP modules** for student/customer records, orders/logistics, reporting/documents, and workflow/task management.
- Describe database operations precisely: PostgreSQL read replication plus a separately operated Hasura read service; do not call Hasura itself a database replica.
- Add role-appropriate operational ownership: GitHub token and repository/environment secrets management, server-side debugging and production troubleshooting, DNS/domain management, Nginx configuration, self-hosted Redis and BookStack, and on-demand Hetzner report-generation/processing servers.
- Make `greedandfear.in` visible in every Greed & Fear project heading while retaining the hyperlink.
- Shorten the shared certification to `Microsoft Technology Associate -- Microsoft, 2021`.

## Implementation Steps

1. Update shared content in `resumes/resume_common.tex`.
   - Shorten the certification name.
   - Preserve existing 1-inch margins, Aptos font, 10.5-point body size, 12.3-point baseline, standard section headings, visible contact links, and internship spacing.

2. Update leadership and architecture bullets across the seven `resumes/Johnson_Rebeiro_*_Resume.tex` files.
   - Use the cross-team requirements, architecture planning, and frontend/backend/database delegation achievement in Python, Backend, Forward Deployed, Full Stack Developer, and Full Stack Software Engineer variants.
   - Retain infrastructure-focused leadership wording in Cloud and DevOps while mentioning cross-team coordination only where it improves the role match.

3. Replace outdated scale and automation claims consistently.
   - Remove all `61 documents` breakdowns.
   - Add report/remedial-workbook generation for approximately 2,000 students daily.
   - Replace every weekly automation-savings claim with approximately 10 staff-hours daily.
   - Change every migration-project claim from `100--500 GB` to exactly `150 GB`.

4. Consolidate the evaluation and image-processing story.
   - Describe the finalized 11-stage automated evaluation pipeline in Python, Backend, Forward Deployed, Full Stack, DevOps, and Cloud variants.
   - Include OCR/OMR engine implementation and integration, barcode identification, and approximately 60% file-size reduction from image compression.
   - Keep AI evaluation, retries, checkpoints, fallback, autoscaling, or throughput details according to each target role; avoid duplicating the same pipeline in both experience and projects.

5. Replace package references everywhere.
   - Remove `lb_tech_handler`, version `1.8.1`, PyPI, `6 developers`, and `12 repositories` wording.
   - Use `company-private Python package` with `10+ internal repositories` and `6+ teams`.
   - Retain relevant capabilities such as database pooling, file operations, and multi-provider object-storage access.

6. Add CRM/ERP experience without keyword stuffing.
   - Full Stack variants: emphasize React/Next.js interfaces for internal CRM/ERP modules supporting student/customer records, logistics/orders, reports/documents, and workflow/task status.
   - Backend variant: emphasize APIs, authentication, rate limiting, database access, and workflows behind those modules.
   - Forward Deployed variant: emphasize requirements gathering, process mapping, rollout, and iteration for the same modules.
   - Mention CRM/ERP in skills only where the corresponding experience bullet appears.

7. Add operational ownership selectively.
   - DevOps and Cloud: cover GitHub tokens/secrets, DNS/domain and Nginx configuration, self-hosted Redis/BookStack, PostgreSQL replication, separate Hasura read service, server troubleshooting, and on-demand Hetzner report/processing capacity.
   - Backend/Python/Full Stack: include a shorter server-side debugging and production troubleshooting bullet, plus the database/read-service responsibility where relevant.
   - Forward Deployed: focus on rollout troubleshooting rather than a long infrastructure inventory.
   - Merge or replace existing bullets rather than increasing bullet counts.

8. Update projects.
   - Render project headings similar to `Greed & Fear Market Intelligence Platform -- greedandfear.in` with the visible text linked to `https://greedandfear.in/`.
   - Change every zero-downtime migration project to 150 GB.
   - Make Hetzner projects explicitly describe on-demand deployment of report-generation or processing servers.
   - Rename the package project to `Company-Private Python Package`.

9. Preserve role differentiation and two-page density.
   - Python: prioritize Python automation, OCR/OMR, report generation, package reuse, and 10x performance.
   - Backend: prioritize architecture, PostgreSQL, the 11-stage pipeline, private package, CRM/ERP APIs, and failure recovery.
   - DevOps: prioritize secrets, servers, DNS/Nginx, monitoring, replicas/read service, Redis/BookStack, Hetzner provisioning, and troubleshooting.
   - Cloud: prioritize workload placement, storage, replicas/read service, provider automation, Hetzner capacity, and operations.
   - Forward Deployed: prioritize requirements, architecture, delegation, CRM/ERP workflows, rollout, and measurable automation savings.
   - Full Stack Developer/Software Engineer: prioritize CRM/ERP interfaces, backend ownership, pipeline integration, and end-to-end delivery.
   - Remove lower-value or duplicate bullets before changing font size, margins, or line spacing.

10. Build and validate.
   - Run `resumes/build.ps1` to rebuild all seven current PDFs and dated copies.
   - Confirm every build succeeds and every current PDF remains exactly two pages.
   - Inspect logs before cleanup, or temporarily adjust validation flow, for overfull boxes and compilation warnings.
   - Run `pdftotext -layout` on every PDF and verify section order, visible URLs, certification text, `greedandfear.in`, new metrics, and absence of broken words.
   - Use `pdffonts` to confirm embedded Aptos Unicode fonts.
   - Visually inspect at least the densest Cloud/DevOps resume and one application/full-stack resume for spacing, clipping, heading separation, and page balance.
   - Search all resume sources to ensure obsolete claims are gone: `61 documents`, `5--15 staff-hours weekly`, `lb_tech_handler`, `1.8.1`, `6 developers`, `12 repositories`, migration `100--500 GB`, and `Introduction to Programming Using Python`.

## Risks and Guardrails
- The new daily savings metric is materially stronger than the old weekly metric; use `approximately 10 staff-hours daily` consistently and do not multiply it by employee count.
- Phrase the 2,000 scale as students served by daily report/workbook generation, not as 2,000 reports plus 2,000 workbooks unless separately verified.
- Phrase compression as file-size reduction, not quality reduction.
- Do not invent CRM/ERP finance, billing, inventory, payroll, or HR functions.
- Do not describe the separate Hasura read service as a Hasura database replica.
- Do not recreate the absent Curveglass resume unless separately requested; this plan covers the seven resumes currently listed by `build.ps1`.
