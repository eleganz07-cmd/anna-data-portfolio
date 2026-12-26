-- BigQuery Standard SQL. Set your project as active; create dataset healthcare_payment_integrity.
SELECT
  (SELECT COUNT(*) FROM `healthcare_payment_integrity.adjudicated_claims`) AS claim_rows,
  (SELECT COUNT(DISTINCT claim_id) FROM `healthcare_payment_integrity.adjudicated_claims`) AS unique_claims,
  (SELECT COUNT(*) FROM `healthcare_payment_integrity.payments`) AS payment_rows,
  (SELECT COUNT(DISTINCT payment_id) FROM `healthcare_payment_integrity.payments`) AS unique_payments,
  (SELECT COUNT(*) FROM `healthcare_payment_integrity.payments` p LEFT JOIN `healthcare_payment_integrity.adjudicated_claims` c
    ON p.claim_id = c.claim_id WHERE c.claim_id IS NULL) AS orphan_payments;
