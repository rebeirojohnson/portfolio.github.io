# Resume Metrics Update Plan

## Goal
Add the newly confirmed metrics to all six role-targeted resumes without inventing measurements, increasing page count beyond two pages, or weakening role-specific emphasis.

## Confirmed Metrics
- Report automation: one average 30-student class produces 61 documents in one click: 30 student reports, 30 remedial workbooks, and 1 class report.
- Report performance: retain the existing verified `10x faster` generation claim; no absolute generation duration is available.
- Internal package adoption: `lb_tech_handler` is used by 6 developers across 12 repositories.
- Database migration: migrated 100--500 GB of production PostgreSQL data over one week with no service downtime.
- Monitoring: retain `5+ servers`; no additional service/container count is available.
- Autoscaling: retain qualitative load-based scaling; no verified worker/server range is available.

## Implementation
1. Update `resumes/resume_johnson_dubai_{backend,python,devops,cloud,forward_deployed,full_stack}.tex`.
2. Replace qualitative report-generation wording rather than adding extra bullets where possible:
   - State that one-click generation produced 61 documents for an average 30-student class.
   - Define the output mix as 30 student reports, 30 remedial workbooks, and 1 class report.
   - Preserve frontend-configurable LaTeX/MiKTeX generation, automated delivery channels, and the `10x faster` claim where currently relevant.
3. Quantify package adoption in each relevant experience/project bullet as 6 developers across 12 repositories while preserving co-development wording and package capabilities.
4. Expand the `Zero-Downtime Database Migration` project in every variant to include 100--500 GB of production PostgreSQL data, the one-week duration, and no service downtime.
5. Keep role emphasis:
   - Backend/Python: throughput, package reuse, orchestration, and document generation.
   - DevOps/Cloud: deployment, storage, migration, monitoring, and capacity support.
   - Forward Deployed: teacher workflow and operational outcome.
   - Full Stack: frontend controls and one-click generation experience.
6. Do not add unverified accuracy, success-rate, latency, MTTR, worker-count, server-count, or cost-saving metrics.
7. Preserve the shared layout in `resumes/resume_common.tex`: photograph, 1-inch A4 margins, 10.5-point Latin Modern body text, ATS extraction support, and deliberate two-page break.

## Validation
1. Run `resumes/build.ps1` to rebuild all six current PDFs and dated copies under `resumes/builds/2026-12-12/`.
2. Confirm every PDF is exactly two pages.
3. Extract PDF text and verify each variant contains:
   - `61 documents`, `30 student reports`, `30 remedial workbooks`, and `1 class report`.
   - `6 developers` and `12 repositories` near `lb_tech_handler`.
   - `100--500 GB`, `one-week`, and `no service downtime` in the migration project.
4. Verify section order, ATS-readable text, photograph rendering, and all five contact links.
5. Render representative pages and inspect for clipping, cramped bullets, awkward wrapping, or orphaned headings.
6. Run `git diff --check` and review source/PDF diffs without reverting unrelated worktree changes.
