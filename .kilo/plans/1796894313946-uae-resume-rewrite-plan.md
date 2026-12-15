# UAE Resume Rewrite Plan

## Goal

Rewrite and regenerate six ATS-friendly UAE technical resumes while preserving factual accuracy, official employment titles, contact links, and the existing LaTeX build architecture. Each PDF must be readable, text-selectable, hyperlink-enabled, and no longer than two pages.

## Confirmed Decisions

- Employment: Software Development Engineer, March 2023-present; Software Developer Intern, August 2022-March 2023; Learn Basics (Lighting Bees Private Limited).
- Position experience as nearly four years of full-time engineering experience as of December 2026. Internship is additional combined experience, not full-time tenure.
- Leadership is functional project leadership of a six-developer team, not formal people management.
- Candidate is immediately available. Visa status is unknown and must be omitted.
- Forward Deployed positioning is based on internal stakeholder solution delivery; do not claim direct customer meetings, demos, onboarding, workshops, training, or on-site implementation.
- Frontend positioning is contributor-level and backend-focused, not primary frontend ownership.
- Supplied business/performance metrics are confirmed.
- The 11-stage claim refers to the production Lapis document-scanning workflow. One top-level job is one uploaded document/PDF, not one page or AI request.
- Typical Lapis volume is 500-2,000 uploaded documents per day, with peak volume above 2,000. Use this unified wording instead of presenting two conflicting daily metrics.
- Queue architecture is system-specific: legacy Learnyst events used Kafka; Lapis scanner/post-exam work uses Redis; newer durable optimizer, marking-scheme, and SharePoint jobs use PostgreSQL polling; knowledge tracing includes Redis streams.
- Dedicated dead-letter handling is source-supported for Lapis scan, Class 10 post-exam, and knowledge-tracing Redis workflows.
- Terraform must be removed. Hetzner automation is on-demand Python/provider-API provisioning, not autoscaling.
- GitHub Actions was used in production and may remain in DevOps/backend delivery skills.
- Prometheus, Grafana, and Sentry were personally operated in production.
- Native MinIO replication was operated in production. Recovery wording remains conservative: replication, daily backups, and restoration procedures, with no RPO/RTO or scheduled-test frequency.
- Production cloud scope includes AWS EC2, AWS S3, Google Cloud Storage, Cloudflare R2, Hetzner Cloud/Object Storage, and MinIO. Explain provider decisions without numeric savings claims.
- Greed & Fear is an independently owned end-to-end deployed platform for six internal users. Verified stack: FastAPI, async SQLAlchemy/asyncpg, PostgreSQL, React/Vite/TypeScript, Hasura/GraphQL, JWT/session authentication, scheduled ingestion workers, Docker Compose, Prometheus, and Grafana.
- `lb_tech_handler` 1.8.1 is a co-authored PyPI package. Use `co-developed and published`; source shows pinned adoption across multiple repositories/services, but do not imply sole authorship.
- The seventh Applied AI/AI Backend resume is not approved and must not be created.

## Conservative Accuracy Rules

- Remove Terraform; no Terraform source was found and the user confirmed removal.
- Replace autoscaling with on-demand Hetzner provisioning: server listing, creation, deletion, Ubuntu provisioning, SSH-key configuration, and Docker bootstrap.
- Separate legacy Kafka experience from newer Redis- or PostgreSQL-backed worker systems. Do not imply Kafka powers the current AI pipeline.
- Dedicated Redis dead-letter queues/streams may be claimed only for the source-supported Lapis scan, Class 10 post-exam, and knowledge-tracing workflows. Use generic failed-job handling for PostgreSQL-backed jobs.
- Do not state RPO, RTO, backup retention, restoration-test frequency, uptime, cost savings, SLA, or incident-reduction percentages.
- Do not claim AWS IAM, VPC, EKS, ECS, RDS, Route 53, CloudWatch, Kubernetes, Helm, Ansible, Jenkins, Argo CD, ELK, or similar unsupported technologies.
- Distinguish real AWS S3 from S3-compatible MinIO/Hetzner storage. All confirmed providers may be listed, but architecture bullets must identify the actual service used.
- Do not claim ML research, model training, fine-tuning, or foundation-model development.
- Greed & Fear may use verified source details, but mention the six-internal-user count at most once per resume and do not imply public scale.
- Describe Lapis as an 11-stage workflow processing 500-2,000 uploaded documents/PDFs daily with peaks above 2,000. Keep the separate `1,000 answer sheets within two hours` AI-evaluation metric distinct.
- The user confirmed the 11-stage count as an operational fact, but the repository does not define a canonical stage list. Do not enumerate or invent the stages.

## Files To Modify

1. `resumes/resume_common.tex`
2. `resumes/resume_johnson_dubai_backend.tex`
3. `resumes/resume_johnson_dubai_python.tex`
4. `resumes/resume_johnson_dubai_devops.tex`
5. `resumes/resume_johnson_dubai_cloud.tex`
6. `resumes/resume_johnson_dubai_forward_deployed.tex`
7. `resumes/resume_johnson_dubai_full_stack.tex`
8. Generated `resumes/resume_johnson_dubai_*.pdf` files

Preserve `resumes/build.ps1` unless a minimal validation/build correction is required.

Treat `C:\GITHUB\LB` and `C:\GITHUB\Personal\Greed-and-fear` as read-only evidence sources. Do not modify those repositories or copy any embedded credentials into resume sources, logs, or generated PDFs.

## Implementation Steps

1. **Modernize the shared template**
   - Remove the photograph, `graphicx` dependency if unused, and icon-driven contact layout.
   - Replace the split/minipage header with a compact centered plain-text header.
   - Preserve clickable email, phone, LinkedIn, GitHub, and portfolio links.
   - Add `Immediately available` in a restrained header/contact line; do not mention visa.
   - Retain single-column body layout, `glyphtounicode`, readable font size, and ATS-safe extraction.
   - Standardize spacing, section headings, bullets, punctuation, date format, and project labels.

2. **Apply the common section structure to every role**
   - Name, target designation, contact details
   - Professional Summary
   - Technical Skills
   - Professional Experience
   - Selected Projects
   - Education
   - Relevant Certifications
   - Delete the standalone Technical Highlights section.
   - Keep employer achievements primarily in Professional Experience. Use projects only for distinct technical depth and label them `Employer Project` or `Independent Project`.

3. **Standardize common employment and education**
   - Preserve official title: `Software Development Engineer`.
   - Present internship separately and mention transition to full-time only once.
   - Use `March 2023-Present` and `August 2022-March 2023` consistently.
   - Education: `Bachelor of Engineering — Electronics & Communication`, Yenepoya Institute of Technology, Mangalore, India, `2019-2023`.
   - Remove CGPA.
   - Retain Microsoft Technology Associate: Introduction to Programming Using Python.
   - Retain Google Introduction to Git and GitHub only if space permits.
   - Remove HackerRank Python Basic and IIT Bombay Java/LaTeX certifications.

4. **Rewrite Backend resume as the primary version**
   - Target: `Backend Software Engineer`.
   - Summary: 40-65 words; nearly four years full-time; Python backend ownership; 15+ schools; six-developer technical leadership; 50% API improvement.
   - Prioritize Python, Django, DRF, FastAPI, REST, GraphQL, PostgreSQL, advanced SQL, `psycopg2`, connection pooling, Redis, async/background processing, auth, Vertex AI/Gemini, Docker, and reliability.
   - Include legacy Kafka accurately and separately from current Redis/PostgreSQL worker systems.
   - Describe the production Lapis system as an 11-stage distributed scanning workflow processing 500-2,000 uploaded documents/PDFs daily, with peak volume above 2,000, across 5+ servers.
   - Tie Redis queues, retries, idempotency, checkpoints, and dead-letter handling to Lapis; tie structured AI validation/model fallback to the downstream Vertex AI/Gemini evaluation workflow rather than presenting them as one undifferentiated pipeline.
   - Reduce infrastructure detail not directly supporting backend ownership.

5. **Rewrite Python resume**
   - Target: `Python Software Engineer`.
   - Emphasize Python architecture, Django/FastAPI, asyncio/concurrent I/O, background workers, PostgreSQL/SQL, Redis, Kafka, OpenCV, document automation, ETL/data pipelines, AI APIs, validation, exception handling, and retries.
   - Remove basic tooling such as pip and virtualenv from prominent skills.
   - Mention Black, isort, and mypy as supporting practices.
   - Include testing only as verified hands-on engineering, not as a headline specialty.
   - State that Johnson co-developed and published `lb_tech_handler`, a reusable PyPI package pinned across multiple internal services. Do not imply sole authorship or use a developer-adoption count.

6. **Rewrite DevOps resume**
   - Target: `DevOps & Infrastructure Engineer`.
   - Prioritize Linux/Ubuntu, Docker/Compose, repeatable deployments, Nginx, TLS, SSH, firewalls, Python automation, health checks, monitoring, database operations, backup procedures, incident management, troubleshooting, runbooks, and documentation.
   - Retain 5+ servers, 2-3 daily deployments, under-15-minute deployments, sub-one-minute replication lag, daily backups, 100-500 GB data, and after-hours escalation as confirmed metrics.
   - Include confirmed production Prometheus, Grafana, and Sentry experience.
   - Include GitHub Actions as production CI/CD experience, but do not invent workflow counts or deployment-frequency attribution.
   - Include native MinIO replication, PostgreSQL replication below one minute of lag, daily backups, and restoration procedures; omit RPO/RTO, retention, and scheduled restore-test frequency.
   - Remove Terraform and production autoscaling claims.
   - Reframe Greed & Fear around containers, deployment, health checks, and reliability using only existing verified facts.

7. **Rewrite Cloud resume**
   - Target: `Cloud Infrastructure Engineer`.
   - Differentiate from DevOps through compute/storage architecture, provider evaluation, workload placement, object storage, provisioning, replication, recovery, security, capacity, and resource decisions.
   - Include confirmed production AWS EC2, AWS S3, Google Cloud Storage, Cloudflare R2, Hetzner Cloud/Object Storage, and MinIO experience.
   - Explain provider selection using cost, workload fit, storage requirements, reliability, and performance without numeric savings claims.
   - Keep native MinIO replication distinct from application-level Hetzner-to-SharePoint synchronization.
   - Remove unquantified cloud cost-savings and established autoscaling claims.
   - Present Hetzner-to-SharePoint synchronization and multi-provider document storage as architecture examples without duplicating experience bullets.

8. **Rewrite Forward Deployed resume**
   - Target: `Forward Deployed Engineer | Python & AI Solutions`.
   - Emphasize internal requirements analysis, process mapping, solution design, Python/AI engineering, API integrations, workflow automation, rapid prototyping, end-to-end delivery, stakeholder coordination, production troubleshooting, and iteration.
   - Prioritize the 15+ school examination platform, AI answer-sheet evaluation, 5,000-student remedial workflow, Microsoft 365, messaging integrations, courier tracking, n8n, and 5-15 staff-hours saved weekly.
   - Use `internal stakeholders` and `operations teams`; do not imply external customer ownership.
   - Remove or deprioritize intern interviewing/hiring.

9. **Rewrite Full Stack resume**
   - Target: `Python Full Stack Developer (Backend-Focused)`.
   - Rename `Frontend Support` to `Frontend Engineering` or `Web Application Development`.
   - Keep backend dominant: Python, Django/DRF, FastAPI, PostgreSQL, Redis, REST/GraphQL, auth, Docker/deployment.
   - Accurately describe contributor-level work on the existing Next.js/React/TypeScript internal dashboard: forms, tables, charts, authentication flows, document/file workflows, API integration, and asynchronous job status interfaces.
   - Do not claim advanced frontend specialization, Redux, Zustand, or primary UI/UX ownership.
   - Present Greed & Fear as personally owned end to end: FastAPI/async SQLAlchemy/PostgreSQL backend; React/Vite/TypeScript frontend; Hasura/GraphQL and JWT/session auth; scheduled ingestion workers; Docker Compose; Prometheus/Grafana.
   - State `six internal users` once at most, preferably in the Full Stack or Forward Deployed version, and omit it where it distracts from the target role.

10. **Tailor projects rather than repeating one description**
    - Backend: FastAPI, async SQLAlchemy/asyncpg, PostgreSQL schema, authenticated Hasura proxy, idempotent market-data workers.
    - Python: ingestion, normalization, scheduled workers, idempotent polling, resumable imports.
    - DevOps: multi-service Docker Compose, restart policies, reverse-proxied API, Prometheus/Grafana, PostgreSQL/node/container exporters.
    - Cloud: deployed service topology, persistent data, network boundaries, storage/provider decisions; do not claim unverified hosting details.
    - Forward Deployed: internal member requirements, end-to-end implementation, operational iteration for six internal users.
    - Full Stack: React/Vite/TypeScript UI, FastAPI APIs, auth, GraphQL proxy, market dashboards, background ingestion.
    - Keep Greed & Fear explicitly labeled `Independent Project`.

11. **Build PDFs**
    - Run `resumes/build.ps1` from the repository root or resumes directory as designed.
    - Resolve LaTeX compilation warnings that cause broken links, overfull lines, missing glyphs, or bad page breaks.
    - Do not reduce readability merely to force one page.

12. **Validate all generated outputs**
    - Confirm exactly six PDFs were generated.
    - Confirm each PDF is one or two pages, never more than two.
    - Extract text and verify section order, readable characters, dates, metrics, and absence of photograph/CGPA/removed certifications/Technical Highlights.
    - Verify email, phone, LinkedIn, GitHub, and portfolio link annotations remain functional.
    - Visually inspect every page for orphan headings, clipped text, excessive whitespace, awkward wrapping, inconsistent margins, and page-break problems.
    - Compare source/PDF content against the originals and ensure no confirmed metric or official designation was lost.
    - Search final sources for unsupported terms: Terraform, autoscaling, Kubernetes, Helm, Ansible, Jenkins, Argo CD, ELK, IAM, VPC, EKS, ECS, RDS, Route 53, CloudWatch, RPO, RTO, uptime, SLA, and cost savings.

## Expected Role-Specific Summaries

Each summary must be unique, 40-65 words, name the target role, use `nearly four years of full-time experience`, include role-specific technologies/ownership, and contain one or two confirmed outcomes. Avoid `passionate`, `hardworking`, `results-driven`, `dynamic professional`, and generic keyword lists.

Use these drafts as the baseline, adjusting only for line fit without changing meaning:

- **Backend:** `Backend Software Engineer with nearly four years of full-time experience designing and operating Python services, distributed processing workflows, and data-intensive education platforms. Owns Django, Django REST Framework, FastAPI, PostgreSQL, Redis, and AI-integrated systems supporting 15+ schools, with experience leading a six-developer project team, improving API response times by 50%, and resolving production incidents.`
- **Python:** `Python Software Engineer with nearly four years of full-time experience developing production APIs, distributed workers, document-processing systems, and AI-integrated automation. Builds maintainable Django and FastAPI applications using PostgreSQL, Redis, asyncio, and concurrent processing, with measurable impact including 10x faster PDF generation, 50% faster APIs, and workflows supporting 15+ schools.`
- **DevOps:** `DevOps & Infrastructure Engineer with nearly four years of full-time software engineering experience operating Linux-based application infrastructure across 5+ servers. Owns containerized deployments, GitHub Actions, Nginx, monitoring, database operations, backups, and production troubleshooting, supporting 2-3 deployments per day in under 15 minutes while coordinating incident response and engineering delivery.`
- **Cloud:** `Cloud Infrastructure Engineer with nearly four years of full-time software engineering experience designing and operating compute, storage, database, and application infrastructure across AWS, Google Cloud, Cloudflare, Hetzner, and MinIO. Evaluates workload placement by cost, performance, reliability, and storage needs while owning provider automation, replication, backup, security, and production operations.`
- **Forward Deployed:** `Forward Deployed Engineer with nearly four years of full-time experience translating internal operational requirements into deployed Python, AI, and workflow-automation solutions. Delivers systems from process analysis and technical design through integration, rollout, troubleshooting, and iteration, including examination workflows used by 15+ schools, AI answer-sheet evaluation, Microsoft 365 integrations, and automation saving 5-15 staff-hours weekly.`
- **Full Stack:** `Backend-focused Python Full Stack Developer with nearly four years of full-time experience delivering Django, FastAPI, PostgreSQL, and Redis applications with production web interfaces. Builds APIs, authentication flows, operational dashboards, forms, charts, and workflow tools using React and Next.js while retaining ownership of backend architecture, deployment, performance, and reliability for systems supporting 15+ schools.`

## Role Content Allocation

Keep employer experience focused on organizational ownership and results; use Selected Projects for non-duplicative architecture detail.

### Backend Software Engineer

- Experience: early engineering hire; Django/DRF/FastAPI service ownership; 15+ schools; six-developer project leadership; code review and technical decisions; 50% API improvement; 5+ server incident/release ownership; 5,000-student adaptive worksheet delivery.
- Employer project: Lapis 11-stage Redis-backed scanner, 500-2,000 documents/day with peaks above 2,000, retries/idempotency/checkpoints/dead-letter queues; downstream Vertex AI/Gemini evaluation with structured validation and fallback.
- Independent project: Greed & Fear backend only--FastAPI, async SQLAlchemy/asyncpg, normalized PostgreSQL schema, authenticated Hasura proxy, idempotent background ingestion.
- Do not feature the six-user count in this version.

### Python Software Engineer

- Experience: Python application architecture; 10x PDF generation improvement; 50% API improvement; OpenCV/barcode automation at approximately 90% identification; courier automation for 50+ daily shipments; 5-15 staff-hours saved weekly.
- Employer project: Vertex AI/Gemini answer-sheet evaluation, bounded concurrency, structured response validation, fallback/retry/backoff, and 1,000 answer sheets within two hours.
- Employer project: `lb_tech_handler` co-development/publication and multi-service adoption.
- Independent project: Greed & Fear scheduled ingestion and normalization workers, idempotent polling, resumable imports, and async database access.

### DevOps & Infrastructure Engineer

- Experience: 5+ Linux servers; Docker/Compose; GitHub Actions; Nginx/TLS/SSH/firewalls; 2-3 daily deployments under 15 minutes; Prometheus/Grafana/Sentry; PostgreSQL replication below one minute; daily backups for 100-500 GB; native MinIO replication; restoration procedures; after-hours escalation.
- Employer project: on-demand Hetzner Cloud API provisioning with Ubuntu, SSH keys, labels, and Docker bootstrap. Explicitly avoid `autoscaling` and `Terraform`.
- Independent project: Greed & Fear multi-service Compose deployment, restart policies, network boundaries, persistent volumes, reverse-proxied API, Prometheus/Grafana, PostgreSQL exporter, node exporter, and cAdvisor.
- Do not feature stock-market functionality or user count.

### Cloud Infrastructure Engineer

- Experience: workload placement across AWS EC2/S3, Google Cloud Storage, Cloudflare R2, Hetzner Cloud/Object Storage, and MinIO; provider decisions by cost, performance, reliability, storage, and workload fit; replication, backup, network security, and production operations.
- Employer project: multi-provider document storage and one-way Hetzner-to-SharePoint synchronization with source-of-truth rules, reconciliation, path normalization, stale-file handling, and recovery.
- Employer project: Hetzner provider-API compute provisioning; describe it as on-demand provisioning rather than IaC/autoscaling.
- Independent project: Greed & Fear service topology only where hosting facts are visible; do not invent its provider or claim numeric cloud savings.

### Forward Deployed Engineer | Python & AI Solutions

- Experience: internal stakeholder requirements/process analysis; six-developer coordination; examination workflows for 15+ schools; 5,000-student program; 1,000 answer sheets within two hours; remedial worksheets within three hours; Microsoft 365/messaging/courier integrations; 50+ shipments/day and 5-15 hours/week saved.
- Employer project: examination intake-to-evaluation-to-remediation workflow with Python, Vertex AI/Gemini, validation, rollout support, and operational exception handling.
- Employer project: courier and n8n workflow automation with Microsoft 365 and messaging integrations.
- Independent project: Greed & Fear requirements-to-deployment story for six internal users. Do not describe those users as customers.

### Python Full Stack Developer (Backend-Focused)

- Experience: Django/DRF/FastAPI APIs, PostgreSQL/Redis, auth, background jobs, 50% API improvement, deployments, and contributor-level work on the Learn Basics Next.js/React/TypeScript dashboard.
- Employer project: internal dashboard forms, tables, charts, authentication flows, file/document interfaces, API integration, and async job-status polling. Use `contributed to`, not primary-ownership wording.
- Independent project: Greed & Fear end-to-end ownership--React/Vite/TypeScript UI, FastAPI backend, JWT/HttpOnly sessions, Hasura/GraphQL proxy, PostgreSQL, scheduled workers, and Docker Compose.
- State six internal users once in this project entry; do not frame it as scale.

## Risks And Handling

- **Content exceeds two pages:** remove low-value bullets/certification first, then tighten repetition and spacing; do not shrink below a readable size.
- **Metrics become conflated:** preserve exact nouns (`jobs`, `documents`, `answer sheets`, `students`, `shipments`) and never substitute one for another.
- **Unsupported source claim:** omit or qualify it; code presence proves exposure, not necessarily production ownership.
- **ATS extraction regression:** simplify the header further and avoid layout tables/minipages rather than adding visual complexity.
- **Dirty worktree/generated PDFs:** do not revert unrelated user changes; overwrite only the six requested generated PDFs and intended LaTeX sources.

## Completion Criteria

- Six role-specific sources and PDFs updated.
- No photo, CGPA, Technical Highlights, or low-value certifications.
- Official employment designation and accurate tenure preserved.
- Every resume has distinct targeting, summary, skills, experience emphasis, and project wording.
- All PDFs are at most two pages, text-selectable, readable, and hyperlink-enabled.
- No unresolved claim is presented as established production experience.
