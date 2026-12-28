USE insurelytics;

-- Row counts (expected 15000, 155, 5390)
SELECT 'contracts' AS table_name, COUNT(*) AS total_rows FROM contracts
UNION ALL
SELECT 'claims', COUNT(*) FROM claims
UNION ALL
SELECT 'vehicles', COUNT(*) FROM vehicles;

-- Duplicate claim IDs (expected: no rows)
SELECT claim_id, COUNT(*) AS times
FROM claims
GROUP BY claim_id
HAVING COUNT(*) > 1;

-- Claims without a contract (expected: 0)
SELECT COUNT(*) AS orphan_claims
FROM claims AS cl
LEFT JOIN contracts AS c ON c.contract_id = cl.contract_id
WHERE c.contract_id IS NULL;

-- Vehicles without a contract (expected: 0)
SELECT COUNT(*) AS orphan_vehicles
FROM vehicles AS v
LEFT JOIN contracts AS c ON c.contract_id = v.contract_id
WHERE c.contract_id IS NULL;