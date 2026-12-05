# Cloud-Native Harmonised GRC Engine (Eramba Community Edition)

**Module:** Coventry University — 7005SCN Individual Research Project (MSc Cybersecurity Management)  
**Author:** Maxwell Osawaru (Student ID: 16784264)  
**Final Assessed Release Tag:** `v1.0.0-final`  
**Target Domain:** UK Digital Technology SMEs (SIC Codes 62 & 63) — Concurrent NIST CSF 2.0 & ISO/IEC 27001:2022 Compliance  

---

## 1. Project Purpose & Artefact Overview
Small and Medium-sized Enterprises (SMEs) in the UK digital technology sector face mounting dual-compliance pressure across **NIST Cybersecurity Framework (CSF) 2.0** and **ISO/IEC 27001:2022**. Managing overlapping controls in disconnected spreadsheets creates duplicated audit effort, version drift, and delayed executive visibility.

This repository delivers the complete, reproducible **Cloud-Native Harmonised Governance, Risk, and Compliance (GRC) Engine** artefact built upon **Eramba Community Edition** and orchestrated via **Docker Compose** on an Amazon Web Services (AWS) EC2 Linux host (`eu-west-2` London). Rather than modifying Eramba's upstream PHP source code, this artefact operationalises a **no-code relational Common Control Framework (CCF)** ("One Solution, Many Problems") linking **20 canonical internal controls** across **40 overlapping framework clauses** and synthetic enterprise risk scenarios.

---

## 2. Repository Structure

```text
eramba-ccf-harmonisation-7005scn/
├── README.md                                      # Master setup, execution, testing, and governance guide
├── CHANGELOG.md                                   # Progressive development history & v1.0.0-final release notes
├── LICENSE                                        # MIT License for custom configuration, scripts, and CCF mappings
├── .gitignore                                     # Excludes real .env secrets, raw database dumps, and local logs
├── infrastructure/
│   ├── docker-compose.yml                         # Hardened 4-service orchestration (Eramba, MySQL 8.0, Redis 7.2, Cron)
│   ├── .env.example                               # Sanitised environment template with labelled secret placeholders
│   ├── php-custom.ini                             # PHP memory_limit (512M) & timeout overrides for bulk CSV imports
│   └── nginx-reverse-proxy.conf.example           # TLS 1.3 reverse proxy configuration template (TCP 443 -> 127.0.0.1:8080)
├── ccf-mappings/
│   ├── nist_csf2_iso27001_crosswalk.csv           # 20 canonical internal controls mapped across 40 framework clauses
│   └── synthetic_sme_risk_register.csv            # 6 synthetic risk scenarios for NovaCloud FinTech Ltd (UK SIC 62012)
├── database/
│   ├── schema_ccf_extensions.sql                  # Relational schema views & audit verification queries
│   └── eramba_grc_sanitised_seed.sql              # Sanitised SQL seed dataset (zero real credentials or PII)
├── scripts/
│   ├── deploy_and_verify.sh                       # Automated deployment, health-check polling, and port isolation check
│   ├── backup_restore_drill.sh                    # Automated mysqldump snapshot & recovery verification script (TC-08)
│   └── evaluate_benchmarks.py                     # Reproducible Python verification of comparative Excel vs. Eramba metrics
├── testing/
│   ├── test_execution_matrix.md                   # Deterministic verification results (TC-01 through TC-08)
│   └── comparative_scenario_results.csv           # Controlled audit & board-reporting benchmark measurements
├── docs/
│   ├── architecture_topology.md                   # AWS VPC & Docker internal bridge network architecture diagram
│   └── technical_artefact_account.md              # Engineering design decisions, troubleshooting & iterative refinements
└── ethics-and-ai/
    ├── DATA_PROTECTION_STATEMENT.md               # UK GDPR compliance, data sanitisation, and licensing boundaries
    └── AI_ASSISTANCE_DECLARATION.md               # Transparent log of generative AI usage during development
```

---

## 3. Software Requirements & Dependencies

| Dependency | Minimum Specification | Purpose |
| :--- | :--- | :--- |
| **Host Operating System** | Ubuntu 22.04 LTS (64-bit Linux) | Cloud VM host (tested on AWS EC2 `t3.medium`, 2 vCPUs, 4 GB RAM, 30 GB EBS) |
| **Container Engine** | Docker Engine `>= 24.0` & Docker Compose `v2.20+` | Multi-container orchestration and internal bridge networking |
| **Core GRC Image** | `ghcr.io/eramba/eramba:latest` | Self-hosted Eramba Community Edition web application and CLI cron worker |
| **Relational Database** | `mysql:8.0.36` | Persistent InnoDB storage (`utf8mb4`) for CCF mappings, risks, and audits |
| **Cache Broker** | `redis:7.2-alpine` | In-memory session and background queue broker |
| **Python (Optional Analysis)** | Python `>= 3.10` (`pandas`) | Running `scripts/evaluate_benchmarks.py` locally |

---

## 4. Installation & Configuration Instructions

### Step 1: Clone the Repository & Checkout Final Assessed Release
```bash
git clone https://github.com/maxwell-osawaru/eramba-ccf-harmonisation-7005scn.git
cd eramba-ccf-harmonisation-7005scn
git checkout v1.0.0-final
```

### Step 2: Configure Environment Variables (No Hardcoded Secrets)
Copy the template file and replace all `<REPLACE_WITH_...>` placeholders with strong, locally generated credentials:
```bash
cp infrastructure/.env.example infrastructure/.env
chmod 600 infrastructure/.env
nano infrastructure/.env
```
*(Ensure `PUBLIC_ADDRESS` matches your HTTPS domain/endpoint and that outbound HTTPS `TCP 443` access is permitted for Eramba update/support checks).*

### Step 3: Launch the Containerised GRC Stack
```bash
cd infrastructure
docker compose up -d
```
Verify that `eramba-mysql`, `eramba-redis`, `eramba-app`, and `eramba-cron` reach `(healthy)` / `Up` status:
```bash
docker compose ps
```

---

## 5. Running, Loading CCF Data, and Testing

### 5.1 Accessing the Web Interface & Synthetic Test Profiles
Once containers are healthy, configure your reverse proxy (`infrastructure/nginx-reverse-proxy.conf.example`) or establish an SSH local tunnel (`ssh -L 8080:127.0.0.1:8080 ubuntu@<EC2_PUBLIC_IP>`) and navigate to `http://localhost:8080`.

* **Initial Admin Login:** Configure your local administrator account during first-boot setup (no default passwords are stored in this repository).
* **Synthetic Sandbox Persona:** *NovaCloud FinTech Ltd* (fictional 35-employee UK SaaS SME, SIC `62012`).
* **Test RBAC Roles Configured for Evaluation:**
  * `GRC_Admin` (Full configuration, control ownership, and risk register write access)
  * `Control_Owner` (Evidence upload and self-assessment rights for assigned `CTL-*` records)
  * `External_Auditor` (Read-only inspection and PDF/CSV export permissions; tested in `TC-06`)

### 5.2 Importing the Common Control Framework (CCF) Datasets
1. Log in as `GRC_Admin` and navigate to **Compliance Management -> Compliance Packages**.
2. Import the standard framework structures and map internal controls using `ccf-mappings/nist_csf2_iso27001_crosswalk.csv`.
3. Import synthetic enterprise risk records from `ccf-mappings/synthetic_sme_risk_register.csv` under **Risk Management -> Enterprise Risks** and link mitigating `CTL-*` controls.

### 5.3 Executing Automated Verification & Benchmark Scripts
```bash
# 1. Verify container health and port isolation (TC-01)
bash scripts/deploy_and_verify.sh

# 2. Verify database backup & disaster recovery restore time (TC-08)
bash scripts/backup_restore_drill.sh

# 3. Reproduce comparative benchmark metrics (Excel vs. Eramba)
python3 scripts/evaluate_benchmarks.py
```

---

## 6. Known Limitations & Third-Party Licensing Restrictions
1. **Upstream Framework Copyright Restrictions:** Full verbatim text of **ISO/IEC 27001:2022** clauses is protected by ISO/BSI copyright. Accordingly, `ccf-mappings/nist_csf2_iso27001_crosswalk.csv` includes only clause identifiers, short functional titles, and original author-engineered internal control mappings—never full copyrighted ISO standard text.
2. **Community Edition Scope:** Eramba Community Edition does not include proprietary Enterprise REST API webhooks or automated cloud-provider (AWS Security Hub / AWS Config) connectors. Evidence ingestion in this prototype uses scheduled manual/CLI artefact uploads, which aligns with zero-licensing-cost SME constraints.
3. **Outbound Update Connectivity:** Eramba Community Edition periodically validates release metadata against `support-v3.eramba.org`; air-gapped deployment without outbound HTTPS egress is unsupported.

---

## 7. Data Protection, Ethics & Progressive Development
* **Zero Real Personal or Corporate Data:** All names, company profiles (*NovaCloud FinTech Ltd*), risk scores, and audit artefacts in this repository are **100% synthetic**. All secrets in `infrastructure/.env.example` use labelled placeholders. See `ethics-and-ai/DATA_PROTECTION_STATEMENT.md`.
* **Progressive Commit History:** Development progressed across 12 incremental milestones documented in `CHANGELOG.md`, culminating in tag `v1.0.0-final`.
