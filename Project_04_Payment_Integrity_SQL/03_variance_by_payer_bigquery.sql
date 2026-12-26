-- BigQuery Standard SQL. Set your project as active; create dataset healthcare_payment_integrity.
WITH totals AS (
  SELECT claim_id, SUM(payment_amount) AS total_paid
  FROM `healthcare_payment_integrity.payments` GROUP BY claim_id
), variance AS (
  SELECT c.claim_id, c.payer_type, c.allowed_amount,
    COALESCE(t.total_paid, 0) AS total_paid,
    ROUND(COALESCE(t.total_paid, 0) - c.allowed_amount, 2) AS variance_amount
  FROM `healthcare_payment_integrity.adjudicated_claims` c LEFT JOIN totals t ON c.claim_id = t.claim_id
)
SELECT payer_type, COUNT(*) AS claims,
  ROUND(SUM(allowed_amount),2) AS allowed_amount,
  ROUND(SUM(total_paid),2) AS total_paid,
  SUM(CASE WHEN variance_amount > 0.01 THEN 1 ELSE 0 END) AS overpaid_claims,
  SUM(CASE WHEN variance_amount < -0.01 THEN 1 ELSE 0 END) AS underpaid_claims,
  ROUND(SUM(CASE WHEN variance_amount > 0.01 THEN variance_amount ELSE 0 END), 2) AS positive_variance,
  ROUND(SUM(CASE WHEN variance_amount < -0.01 THEN -variance_amount ELSE 0 END), 2) AS negative_variance
FROM variance GROUP BY payer_type ORDER BY positive_variance DESC;
