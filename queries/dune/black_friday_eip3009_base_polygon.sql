-- AgentRails: Black Friday vs the Friday before. EIP-3009 (AuthorizationUsed) native USDC transfers on Base and Polygon, by size.
-- UTC days: 2026-11-20 (Friday before) and 2026-11-27 (Black Friday). EIP-3009 is how x402 settles, but not every EIP-3009 transfer is x402.
-- One Base payer (0x64e8...2c13) is split out: it sent 306,744 transfers to two addresses between 11:37 and 12:16 UTC on Nov 27.
-- Dune 9290275
WITH auth AS (
    SELECT 'base' AS chain, tx_hash, bytearray_substring(topic1, 13, 20) AS authorizer
    FROM base.logs
    WHERE contract_address = 0x833589fcd6edb6e08f4c7c32d4f71b54bda02913
      AND topic0 = 0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5
      AND ((block_time >= TIMESTAMP '2026-11-20 00:00' AND block_time < TIMESTAMP '2026-11-21 00:00')
        OR (block_time >= TIMESTAMP '2026-11-27 00:00' AND block_time < TIMESTAMP '2026-11-28 00:00'))
    UNION ALL
    SELECT 'polygon' AS chain, tx_hash, bytearray_substring(topic1, 13, 20) AS authorizer
    FROM polygon.logs
    WHERE contract_address = 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359
      AND topic0 = 0x98de503528ee59b575ef0c0a2576a82497bfc029a5685b209e9ec333479b10a5
      AND ((block_time >= TIMESTAMP '2026-11-20 00:00' AND block_time < TIMESTAMP '2026-11-21 00:00')
        OR (block_time >= TIMESTAMP '2026-11-27 00:00' AND block_time < TIMESTAMP '2026-11-28 00:00'))
),
t AS (
    SELECT tr.blockchain AS chain,
           CAST(date_trunc('day', tr.block_time) AS date) AS day,
           tr."from" AS payer, tr.amount
    FROM tokens.transfers tr
    JOIN auth a ON a.chain = tr.blockchain AND a.tx_hash = tr.tx_hash AND a.authorizer = tr."from"
    WHERE tr.blockchain IN ('base', 'polygon')
      AND tr.contract_address IN (0x833589fcd6edb6e08f4c7c32d4f71b54bda02913, 0x3c499c542cef5e3811e1192ce70d8cc03d5c3359)
      AND ((tr.block_time >= TIMESTAMP '2026-11-20 00:00' AND tr.block_time < TIMESTAMP '2026-11-21 00:00')
        OR (tr.block_time >= TIMESTAMP '2026-11-27 00:00' AND tr.block_time < TIMESTAMP '2026-11-28 00:00'))
),
g AS (
    SELECT CASE chain WHEN 'base' THEN 'Base' ELSE 'Polygon' END AS "Chain",
           CASE WHEN amount < 1 THEN 'Under $1' ELSE '$1 and up' END AS "Size",
           CASE WHEN payer = 0x64e8ffb436a236da487d1c20ff2548a70cf82c13 THEN 'One wallet (0x64e8...2c13)' ELSE 'Everyone else' END AS "Payers included",
           day, payer
    FROM t
)
SELECT "Chain", "Size", "Payers included",
       format('%,d', COUNT(*) FILTER (WHERE day = DATE '2026-11-20')) AS "Fri Nov 20",
       format('%,d', COUNT(*) FILTER (WHERE day = DATE '2026-11-27')) AS "Black Friday Nov 27",
       format('%+,.0f%%', (COUNT(*) FILTER (WHERE day = DATE '2026-11-27') * 1.0 / NULLIF(COUNT(*) FILTER (WHERE day = DATE '2026-11-20'), 0) - 1) * 100) AS "Change"
FROM g
GROUP BY 1, 2, 3
ORDER BY "Chain", CASE "Size" WHEN 'Under $1' THEN 0 ELSE 1 END, "Payers included"
