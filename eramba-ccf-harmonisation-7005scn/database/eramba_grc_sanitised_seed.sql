-- ==============================================================================
-- SANITISED SEED DATASET (NovaCloud FinTech Ltd — Synthetic SME Sandbox)
-- Contains ZERO personal data, ZERO real company records, ZERO credentials.
-- ==============================================================================

INSERT INTO ccf_reference_crosswalk
(internal_control_id, internal_control_name, control_domain, control_owner, nist_csf2_subcategory, iso_27001_control, audit_cadence, audit_status)
VALUES
('CTL-GOV-01', 'Board Cyber Charter & Quarterly Risk Pack', 'Governance', 'CTO / NED', 'GV.OC-01', 'Clause 5.1', 'Quarterly', 'Passed'),
('CTL-GOV-02', 'Board Cyber Accountability & Role Matrix', 'Governance', 'CTO / NED', 'GV.RR-01', 'A.5.2', 'Quarterly', 'Passed'),
('CTL-GOV-03', 'Enterprise Cyber Risk Appetite & Register Policy', 'Risk Governance', 'CISO / Risk Lead', 'GV.RM-01', 'Clause 6.1.2', 'Semi-Annual', 'Passed'),
('CTL-GOV-04', 'Risk Tolerance Thresholds & KRI Escalation', 'Risk Governance', 'CISO / Risk Lead', 'GV.RM-02', 'A.5.1', 'Semi-Annual', 'Passed'),
('CTL-SUP-01', 'Third-Party SaaS & Cloud Sub-Processor Vetting', 'Supply Chain', 'Procurement / SecOps', 'GV.SC-01', 'A.5.19', 'Annual', 'Passed'),
('CTL-SUP-02', 'Supplier Security Due Diligence & DPA Assurance', 'Supply Chain', 'Procurement / SecOps', 'GV.SC-06', 'A.5.21', 'Annual', 'Passed'),
('CTL-IAM-01', 'Cloud SSO & Hardware FIDO2/Passkey MFA', 'Identity Security', 'Cloud Lead', 'PR.AA-01', 'A.8.5', 'Quarterly', 'Passed'),
('CTL-IAM-02', 'User Lifecycle Provisioning & Access Reviews', 'Identity Security', 'Cloud Lead', 'PR.AA-03', 'A.5.17', 'Quarterly', 'Passed'),
('CTL-IAM-03', 'Non-Human Identity (NHI) & API Secret Rotation', 'Cloud SecOps', 'DevSecOps Lead', 'PR.AA-02', 'A.5.15', 'Monthly', 'Passed'),
('CTL-IAM-04', 'Privileged Access Management & Just-in-Time Elevation', 'Cloud SecOps', 'DevSecOps Lead', 'PR.AA-05', 'A.8.2', 'Monthly', 'Passed'),
('CTL-DAT-01', 'Cloud Storage & RDS AES-256 KMS Encryption', 'Data Protection', 'Data Eng Lead', 'PR.DS-01', 'A.8.24', 'Quarterly', 'Passed'),
('CTL-DAT-02', 'TLS 1.3 In-Transit Encryption & Certificate Lifecycle', 'Data Protection', 'Data Eng Lead', 'PR.DS-02', 'A.5.34', 'Quarterly', 'Passed'),
('CTL-VUL-01', 'Automated CI/CD SAST, SCA & Container Scanning', 'AppSec / SDLC', 'Lead Engineer', 'ID.RA-01', 'A.8.8', 'Monthly', 'Passed'),
('CTL-VUL-02', 'Secure Build Pipeline & Signed Container Provenance', 'AppSec / SDLC', 'Lead Engineer', 'PR.PS-05', 'A.8.25', 'Monthly', 'Passed'),
('CTL-CFG-01', 'Immutable IaC Baseline & Cloud Drift Detection', 'Platform Ops', 'SRE Lead', 'PR.PS-01', 'A.8.9', 'Monthly', 'Passed'),
('CTL-CFG-02', 'Automated Cloud Asset & SaaS Inventory', 'Platform Ops', 'SRE Lead', 'ID.AM-01', 'A.5.9', 'Monthly', 'Passed'),
('CTL-DET-01', 'Centralised Cloud SIEM & CloudTrail Audit Logging', 'SecOps Detection', 'SOC Analyst', 'DE.CM-01', 'A.8.15', 'Monthly', 'Passed'),
('CTL-DET-02', 'GuardDuty Anomaly Detection & Alert Triage', 'SecOps Detection', 'SOC Analyst', 'DE.AE-02', 'A.8.16', 'Monthly', 'Passed'),
('CTL-INC-01', '24/72-Hour Cyber Incident Response Playbook', 'Resilience & IR', 'Incident Commander', 'RS.MA-01', 'A.5.24', 'Annual', 'Passed'),
('CTL-INC-02', 'Backup Immutability & Disaster Recovery Testing', 'Resilience & IR', 'Incident Commander', 'RC.RP-01', 'A.5.29', 'Annual', 'Passed');
