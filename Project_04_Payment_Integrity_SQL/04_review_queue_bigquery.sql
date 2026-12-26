-- BigQuery Standard SQL. Set your project as active; create dataset healthcare_payment_integrity.
WITH totals AS (
  SELECT claim_id, SUM(payment_amount) AS total_paid
  FROM `healthcare_payment_integrity.payments` GROUP BY claim_id
), repeated_ref AS (
  SELECT claim_id, payment_reference FROM `healthcare_payment_integrity.payments`
  GROUP BY claim_id, payment_reference HAVING COUNT(*) > 1
), duplicate_claim AS (
  SELECT DISTINCT claim_id FROM repeated_ref
), flags AS (
  SELECT c.claim_id, c.payer_type, c.service_type, c.allowed_amount,
    ROUND(COALESCE(t.total_paid, 0),2) AS total_paid,
    ROUND(COALESCE(t.total_paid, 0)-c.allowed_amount,2) AS variance_amount,
    CASE WHEN d.claim_id IS NOT NULL THEN 1 ELSE 0 END AS duplicate_reference_flag
  FROM `healthcare_payment_integrity.adjudicated_claims` c
  LEFT JOIN totals t ON c.claim_id=t.claim_id
  LEFT JOIN duplicate_claim d ON c.claim_id=d.claim_id
)
SELECT *, ROW_NUMBER() OVER (
  ORDER BY ABS(variance_amount) DESC, duplicate_reference_flag DESC, claim_id
) AS review_rank
FROM flags
WHERE ABS(variance_amount)>0.01 OR duplicate_reference_flag=1
ORDER BY review_rank;
