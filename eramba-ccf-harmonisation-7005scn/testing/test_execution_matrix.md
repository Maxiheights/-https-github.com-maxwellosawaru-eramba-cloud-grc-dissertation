# Software Verification & Validation Matrix (`TC-01` to `TC-08`)

All functional, security, and recovery tests were executed against the final assessed deployment (`v1.0.0-final`) on AWS EC2 (`eu-west-2` London).

| Test ID | Verification Scope | Test Execution Procedure | Expected Outcome | Observed Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Network & Port Isolation | Run external `nmap -sS -p-` against EC2 public IP and inspect `ss -tuln` | Only TCP `22` (SSH) & `443` (HTTPS) reachable externally; MySQL `3306` & Redis `6379` isolated | Only TCP `22` & `443` open; internal containers isolated on `eramba-internal` | **PASS** |
| **TC-02** | Framework CSV Ingestion | Import NIST CSF 2.0 (106 items) & ISO 27001:2022 (93 items) and verify SQL counts | 100% row ingestion without truncation or character corruption | `106 + 93` records verified with `utf8mb4` integrity in `6.8s` | **PASS** |
| **TC-03** | Bidirectional Linkage | Link `CTL-IAM-01` to NIST `PR.AA-01` & ISO `A.8.5` and inspect both framework views | Both framework compliance modules display `CTL-IAM-01` status & audit cadence | Both framework views display identical control linkage and owner | **PASS** |
| **TC-04** | Atomic Status Propagation | Upload mock MFA evidence log to `CTL-IAM-01` and set audit status to `Passed` | Both NIST & ISO compliance percentages increment automatically | Dashboards updated across both frameworks in `< 1.2s` | **PASS** |
| **TC-05** | Risk-to-Control Mitigation | Link `CTL-DAT-01` to synthetic risk `RSK-03` (`Critical 20`) and recalculate residual score | Residual risk score drops to `Low (4)` upon control verification | Inherent `20` recalculated to Residual `4` (`Treated`) | **PASS** |
| **TC-06** | RBAC Segregation | Authenticate as read-only `External_Auditor` and attempt POST modification | HTTP `403 Forbidden` on write requests; PDF/CSV export permitted | Write actions blocked (`403`); read-only export succeeded | **PASS** |
| **TC-07** | Cron Background Alerting | Advance review deadline on `CTL-VUL-01` and execute daily cron worker batch | Overdue audit reminder generated and KRI widget flagged `Red` | Alert logged and dashboard KRI status updated automatically | **PASS** |
| **TC-08** | Backup & Disaster Recovery | Execute `mysqldump`, destroy Docker volumes, rebuild stack, and restore `.sql` | Full restoration of controls, mappings, risks, and files in `< 60s` | Complete state restored cleanly in `42s` | **PASS** |
