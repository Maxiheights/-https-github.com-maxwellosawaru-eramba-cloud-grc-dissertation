# Technical Artefact Account: Design Decisions, Troubleshooting & Refinements

## 1. Artefact Classification & No-Code Rationale
The artefact produced in this project is a **configured, containerised software system** built on **Eramba Community Edition** rather than a custom-programmed GRC web application. Keeping Eramba's upstream PHP codebase unmodified ensures seamless security patching, zero per-seat licensing overhead, and sustainable maintenance for lean UK SME engineering teams (SIC 62/63).

## 2. Technical Defects Encountered & Engineered Resolutions
* **Defect-01 (Cold-Boot Database Race Condition):** During initial `docker compose up -d` testing, the PHP application container attempted database connection ~4.2 seconds before MySQL 8.0 finished InnoDB buffer pool initialisation, causing transient HTTP 500 errors. Resolved by implementing a native `mysqladmin ping` health check and gating `eramba` and `cron` startup on `condition: service_healthy`.
* **Defect-02 (PHP Memory Limit During Bulk Import):** Ingesting the full 106-subcategory NIST CSF 2.0 package in a single pass exceeded default 128 MB PHP memory limits. Resolved by mounting a read-only `php-custom.ini` override (`memory_limit = 512M`, `max_execution_time = 300`), enabling full framework ingestion in `6.8s`.
* **Defect-03 (Cron Execution & Public Address Routing):** Configured a dedicated background `cron` container executing daily `cake cron` jobs and enforced explicit `PUBLIC_ADDRESS` HTTPS URL configuration in `.env` so audit reminders and KRI widgets update deterministically.
