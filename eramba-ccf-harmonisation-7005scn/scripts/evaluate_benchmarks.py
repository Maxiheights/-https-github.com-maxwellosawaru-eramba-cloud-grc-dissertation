#!/usr/bin/env python3
"""
Reproducible Evaluation Script: Comparative Benchmark Verification (7005SCN)
Validates control deduplication ratio, audit evidence compilation time reduction,
and board reporting efficiency between Excel Baseline and Eramba Cloud-Native Engine.
"""
import os
import pandas as pd

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ccf_path = os.path.join(BASE_DIR, "ccf-mappings", "nist_csf2_iso27001_crosswalk.csv")
bench_path = os.path.join(BASE_DIR, "testing", "comparative_scenario_results.csv")

df_ccf = pd.read_csv(ccf_path)
df_bench = pd.read_csv(bench_path)

unique_controls = df_ccf["Internal_Control_ID"].nunique()
mapped_clauses = df_ccf["NIST_CSF_2_0_Subcategory"].nunique() + df_ccf["ISO_27001_2022_Control"].nunique()
reduction_pct = ((mapped_clauses - unique_controls) / mapped_clauses) * 100

print("=== CCF RELATIONAL HARMONISATION VERIFICATION ===")
print(f"Unified Internal Controls ('Solutions'): {unique_controls}")
print(f"Total External Framework Clauses ('Problems'): {mapped_clauses}")
print(f"Overall Control Record Reduction: {reduction_pct:.1f}%
")

print("=== COMPARATIVE SCENARIO BENCHMARKS (EXCEL VS. ERAMBA) ===")
for _, row in df_bench.iterrows():
    excel_val = float(row["Excel_Baseline_Value"])
    eramba_val = float(row["Eramba_Engine_Value"])
    delta_pct = ((eramba_val - excel_val) / excel_val) * 100
    print(f"- {row['Metric_Name']}: Excel={excel_val} {row['Unit']} | Eramba={eramba_val} {row['Unit']} ({delta_pct:+.1f}%)")
