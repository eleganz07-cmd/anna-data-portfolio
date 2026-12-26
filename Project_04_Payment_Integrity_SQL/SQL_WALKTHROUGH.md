# SQL walkthrough (Chromebook)

**BigQuery:** Open BigQuery. Under your Google Cloud project, click the three dots → Create dataset → healthcare_payment_integrity; choose US. Create a table → Upload → select data/adjudicated_claims.csv → CSV → table name adjudicated_claims → Auto detect → header rows to skip 1 → comma → Create table. Repeat for data/payments.csv as payments. Check claim_id and payment_id are STRING, amount fields numeric and the date columns DATE.

Click + SQL query. Open sql/01_data_quality_bigquery.sql, copy the whole query into the editor, Run. Compare with docs/01_data_quality_results.csv. Repeat for each numbered BigQuery file separately. If BigQuery cannot resolve the table, click the table's three dots → Query table, then replace the table names in backticks with the exact fully qualified project.dataset.table name from your console.

**MySQL 8+:** Create a database named healthcare_payment_integrity. Use an existing MySQL environment with CSV import (e.g., a local or remote server you control) and import the CSVs as adjudicated_claims and payments. Use schema below. Select the database, run the four _mysql.sql files, then compare results. On Chromebook, BigQuery is the primary path; don't pay for a MySQL service simply for this exercise.

```sql
CREATE DATABASE IF NOT EXISTS healthcare_payment_integrity;
USE healthcare_payment_integrity;
CREATE TABLE adjudicated_claims (
  claim_id VARCHAR(20) PRIMARY KEY, payer_type VARCHAR(40),
  service_type VARCHAR(30), allowed_amount DECIMAL(12,2), adjudication_date DATE
);
CREATE TABLE payments (
  payment_id VARCHAR(20) PRIMARY KEY, claim_id VARCHAR(20),
  payment_date DATE, payment_amount DECIMAL(12,2), payment_reference VARCHAR(40)
);
```

## What each query does
1. Count rows and unique keys; identify unmatched payment rows.
2. Find repeated claim + payment reference groups with HAVING COUNT(*) > 1.
3. Add up all payments per claim, then compare with the one allowed amount (avoids double counting); summarize by payer.
4. List flagged claims and use ROW_NUMBER to sort review priority by absolute dollar variance.

Screenshot each result after you actually run it. Upload screenshots to docs/ and link in README. Our CSV result tables are reference outputs, not screenshots of BigQuery.
