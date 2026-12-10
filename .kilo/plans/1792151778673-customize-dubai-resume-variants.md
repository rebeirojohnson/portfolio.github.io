# Customize Dubai Resume Variants

## Goal
Produce six truthful, role-targeted Dubai resumes using `+971 54 385 7954`, the existing portrait, and the same verified employment history. Keep Python Developer as the default portfolio resume, remove non-Dubai and stale snapshots, and keep every variant to two A4 pages.

## Decisions
- Variants: Python Developer, Backend Engineer, DevOps Engineer, Forward Deployed Engineer, Cloud Engineer, and Backend-focused Full Stack Developer.
- Preserve `Python Developer` as the actual employment title in Professional Experience; target titles appear only in the header and summary.
- Body text: 12 pt. Keep the existing readable hierarchy, 0.5-inch margins, photo header, and Projects on page two. Use approximately 11 pt for compact Skills if needed.
- Do not claim direct school/customer interaction. Forward-deployed content must state delivery through the internal operations team.
- Keep `resumes/resume_johnson_dubai.pdf` as the portfolio default.
- Remove the old Bangalore/non-Dubai resume and stale dated Dubai PDFs, including `resume_johnson_dubai_04.pdf` and `resume_johnson_dubai_Dec.pdf`.

## Implementation
1. Refactor `resumes/resume_common.tex` to accept role-specific summary, skill rows, and selected/reordered experience bullets through wrapper-defined macros while retaining safe defaults.
2. Keep shared verified achievements in the common template, but allow each wrapper to replace weaker/general bullets with role-relevant evidence. Avoid duplicating the same fact twice in one variant.
3. Apply these confirmed facts where relevant:
   - PostgreSQL-backed worker queue processing 2,000+ background jobs daily and scaling across workers.
   - REST and GraphQL APIs; JWT/token authentication; caching/rate limiting; PostgreSQL optimization.
   - Prometheus, Grafana, and Sentry for metrics, dashboards, and error monitoring.
   - Docker and Compose, GitHub Actions, Nginx/TLS, and Terraform.
   - AWS EC2/S3, GCS, Cloudflare R2, self-hosted MinIO, Hetzner, SSD Nodes, Contabo, and smaller VPS providers.
   - Ownership of provisioning/hardening, deployment/scaling, backup/recovery, provider selection, monitoring, incidents, and infrastructure decisions as lead backend engineer.
   - Six to ten self-hosted n8n production workflows maintained for two years, including start/end-of-day ETL summaries and data synchronization across SharePoint, Excel, OneDrive, Outlook/email, Teams, PostgreSQL, Notion, and internal systems.
   - Python quality/environment tools: Black, isort, mypy, pip, and virtualenv.
   - Near-real-time market-data scraping from BSE India, Moneycontrol, and related sources.
   - Frontend support limited to HTML/CSS/JavaScript, Django templates, React/Next.js bug fixes, and API integration; do not imply major frontend feature ownership.
4. Customize each wrapper:
   - `resume_johnson_dubai.tex`: Python services, PostgreSQL worker queue, automation, Python tooling, and near-real-time scraping.
   - `resume_johnson_dubai_backend.tex`: REST/GraphQL, JWT, PostgreSQL/Redis, caching/rate limiting, worker scaling, Prometheus/Grafana/Sentry.
   - `resume_johnson_dubai_devops.tex`: Docker/Compose, GitHub Actions, Nginx/TLS, Terraform, monitoring, daily deployments under 15 minutes, replication/recovery.
   - `resume_johnson_dubai_forward_deployed.tex`: requirements gathered through internal operations, 15+ school rollout support, production troubleshooting, cross-team coordination, and n8n integrations. Explicitly avoid direct-customer ownership claims.
   - `resume_johnson_dubai_cloud.tex`: multi-provider infrastructure, AWS EC2/S3, GCS, R2, MinIO, provisioning/hardening, scaling, backups, recovery, monitoring, incidents, and provider selection.
   - `resume_johnson_dubai_full_stack.tex`: label/summary as backend-focused full stack; emphasize end-to-end Python/Django delivery, Django templates, HTML/CSS/JavaScript, API integration, and limited React/Next.js maintenance.
5. Update Skills per variant rather than showing the same generic table in all six. Keep only confirmed tools and order the most relevant category first.
6. Keep `resumes/build.ps1` limited to the six Dubai wrapper files. Remove obsolete source/PDF files without deleting the shared photo.
7. Keep `index.html` pointing to `resumes/resume_johnson_dubai.pdf`.

## Validation
1. Run `resumes/build.ps1`; all six sources must compile successfully and cleanup must leave no LaTeX support artifacts.
2. Confirm every PDF is A4 and exactly two pages.
3. Extract/check PDF text for the correct target title, `Dubai, UAE`, `+971 54 385 7954`, and actual employment title `Python Developer`.
4. Confirm Projects starts on page two and no section heading, list item, skill row, or education entry is orphaned or clipped.
5. Visually inspect the longest header (`Forward Deployed Engineer`) and all two-column Skills tables for wrapping or overlap.
6. Check role-specific keyword presence and factual boundaries, especially no direct school interaction claim and no unsupported frontend ownership.
7. Verify the portfolio resume link opens the rebuilt Python Developer Dubai PDF.
