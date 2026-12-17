SELECT
	CASE
		WHEN c.is_prime_member = 'Yes' THEN 'prime member'
		ELSE 'non-prime member'
	END AS type_membership,
	COUNT(o.order_id) AS order_frequency,
	(ROUND(SUM(o.total_revenue_gbp) / COUNT(o.order_id), 2)) AS aov,
	SUM(o.net_profit_gbp) AS net_profit
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.is_prime_member
