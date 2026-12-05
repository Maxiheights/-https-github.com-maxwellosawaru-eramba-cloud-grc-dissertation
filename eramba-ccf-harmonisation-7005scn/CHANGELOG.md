# Progressive Development & Version History

This changelog documents the iterative engineering progression of the Cloud-Native Harmonised GRC Engine (Module 7005SCN), demonstrating incremental development from initial container prototyping to the final assessed release (`v1.0.0-final`).

## `[v1.0.0-final]` — Final Assessed Submission Release
* **Tag:** `v1.0.0-final`
* **Summary:** Finalised repository structure, verified all eight deterministic test cases (`TC-01` to `TC-08`), sanitised environment templates, and locked artefact documentation for Coventry University assessment.
* **Key Commits in Release Cycle:**
  * `feat(governance): add data protection statement, AI declaration, and final README`
  * `test(dr): validate mysqldump backup and 42s cold volume restore drill (TC-08)`
  * `perf(benchmarks): verify comparative Excel vs Eramba audit latency metrics (-97.2%)`

## `[v0.8.0-beta]` — Relational CCF Cross-Walk & Risk Mitigation Integration
* **Summary:** Engineered and imported the 20 canonical internal controls (`CTL-GOV-01` to `CTL-INC-02`) mapped across 40 overlapping NIST CSF 2.0 and ISO/IEC 27001:2022 clauses alongside 6 synthetic SME risk records (`RSK-01` to `RSK-06`).
* **Key Commits:**
  * `feat(ccf): add 20-control bidirectional crosswalk CSV for NIST CSF 2.0 and ISO 27001:2022`
  * `feat(risk): link synthetic NovaCloud FinTech risk register to mitigating controls`
  * `test(rbac): verify External_Auditor read-only enforcement and HTTP 403 write blocks (TC-06)`

## `[v0.5.0-alpha]` — Fault Remediation & Container Hardening
* **Summary:** Resolved cold-boot database race conditions (`Defect-01`) and PHP memory exhaustion during bulk CSV ingestion (`Defect-02`); isolated database and cache ports to internal bridge networking.
* **Key Commits:**
  * `fix(docker): add mysqladmin ping healthcheck and service_healthy dependency gating`
  * `fix(php): mount read-only php-custom.ini with memory_limit=512M for bulk framework imports`
  * `sec(network): bind web container to 127.0.0.1:8080 behind TLS 1.3 reverse proxy`
  * `feat(cron): add dedicated background cron worker container for daily audit reminders`

## `[v0.1.0-init]` — Initial Infrastructure & Baseline Setup
* **Summary:** Initialised project workspace, AWS EC2 `eu-west-2` Ubuntu 22.04 host configuration, and baseline multi-tab Microsoft Excel comparison workbook.
* **Key Commits:**
  * `chore(init): scaffold repository structure and baseline docker-compose topology`
  * `docs(baseline): construct multi-tab Excel baseline workbook for comparative testing`
