-- MySQL 8+; select healthcare_payment_integrity as your database.
SELECT
  (SELECT COUNT(*) FROM adjudicated_claims) AS claim_rows,
  (SELECT COUNT(DISTINCT claim_id) FROM adjudicated_claims) AS unique_claims,
  (SELECT COUNT(*) FROM payments) AS payment_rows,
  (SELECT COUNT(DISTINCT payment_id) FROM payments) AS unique_payments,
  (SELECT COUNT(*) FROM payments p LEFT JOIN adjudicated_claims c
    ON p.claim_id = c.claim_id WHERE c.claim_id IS NULL) AS orphan_payments;
