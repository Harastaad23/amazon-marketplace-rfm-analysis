SELECT
	'discount',
	SUM(quantity) AS total_quantity,
	SUM(total_revenue_gbp) AS total_revenue,
	SUM(net_profit_gbp) AS total_profit,
	ROUND(SUM(net_profit_gbp) / SUM(total_revenue_gbp), 2) AS revenue_margin
FROM orders
WHERE order_date >= '2026-07-13' AND order_date < '2026-07-18'

UNION

SELECT
	'normal',
	SUM(quantity) AS total_quantity,
	SUM(total_revenue_gbp) AS total_revenue,
	SUM(net_profit_gbp) AS total_profit,
	ROUND(SUM(net_profit_gbp) / SUM(total_revenue_gbp), 2) AS revenue_margin
FROM orders
WHERE order_date >= '2026-07-1' AND order_date < '2026-07-13';