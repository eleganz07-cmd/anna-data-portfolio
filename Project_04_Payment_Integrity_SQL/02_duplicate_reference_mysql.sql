-- MySQL 8+; select healthcare_payment_integrity as your database.
SELECT claim_id, payment_reference, COUNT(*) AS transaction_count,
  ROUND(SUM(payment_amount), 2) AS group_payment_amount
FROM payments
GROUP BY claim_id, payment_reference
HAVING COUNT(*) > 1
ORDER BY group_payment_amount DESC, claim_id;
