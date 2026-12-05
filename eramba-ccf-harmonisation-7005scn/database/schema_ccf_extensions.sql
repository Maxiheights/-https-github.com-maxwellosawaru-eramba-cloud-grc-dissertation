-- ==============================================================================
-- Relational CCF Verification & Reporting Schema Extensions (MySQL 8.0.36)
-- Purpose: Read-only audit verification queries validating bidirectional mapping
--          across Internal Controls, NIST CSF 2.0, ISO/IEC 27001:2022, and Risks.
-- ==============================================================================

CREATE TABLE IF NOT EXISTS ccf_reference_crosswalk (
    internal_control_id VARCHAR(20) PRIMARY KEY,
    internal_control_name VARCHAR(150) NOT NULL,
    control_domain VARCHAR(60) NOT NULL,
    control_owner VARCHAR(80) NOT NULL,
    nist_csf2_subcategory VARCHAR(30) NOT NULL,
    iso_27001_control VARCHAR(30) NOT NULL,
    audit_cadence ENUM('Monthly', 'Quarterly', 'Semi-Annual', 'Annual') NOT NULL,
    audit_status ENUM('Passed', 'Pending', 'Overdue', 'Exception') NOT NULL DEFAULT 'Pending',
    last_verified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Verification Query 1: Confirm 100% deduplication ratio (1 control -> 2 framework clauses)
SELECT
    COUNT(*) AS unified_internal_controls,
    COUNT(DISTINCT nist_csf2_subcategory) AS mapped_nist_clauses,
    COUNT(DISTINCT iso_27001_control) AS mapped_iso_clauses,
    (COUNT(DISTINCT nist_csf2_subcategory) + COUNT(DISTINCT iso_27001_control)) AS total_clauses_satisfied
FROM ccf_reference_crosswalk;

-- Verification Query 2: Executive Board KPI Summary by Control Domain
SELECT
    control_domain,
    COUNT(*) AS total_controls,
    SUM(CASE WHEN audit_status = 'Passed' THEN 1 ELSE 0 END) AS compliant_controls,
    ROUND((SUM(CASE WHEN audit_status = 'Passed' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 1) AS compliance_pct
FROM ccf_reference_crosswalk
GROUP BY control_domain
ORDER BY compliance_pct DESC;
