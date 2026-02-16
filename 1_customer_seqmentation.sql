WITH customer_ltv AS (
	SELECT
		customerkey,
		cleaned_name,
		sum(total_net_revenue) AS total_ltv
	FROM
		cohort_analysis
	GROUP BY
		customerkey,
		cleaned_name
),
customer_segments AS(
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP (
		ORDER BY
			total_ltv
		) AS ltv_25th,
		PERCENTILE_CONT(0.75) WITHIN GROUP (
		ORDER BY
			total_ltv
		) AS ltv_75th
	FROM
		customer_ltv
),
segment_values AS (
	SELECT
		cl.customerkey,
		cl.cleaned_name,
		total_ltv,
		CASE
			WHEN cl.total_ltv <= cs.ltv_25th THEN '1 - Low-Value'
			WHEN cl.total_ltv >= cs.ltv_75th THEN '3 - High-Value'
			ELSE '2 - Mid-Value'
		END AS customer_segment
	FROM
		customer_ltv cl,
		customer_segments cs
)

SELECT
	customer_segment,
	sum(total_ltv) AS total_tv,
	count(customerkey) AS customer_count,
	sum(total_ltv)/count(customerkey) AS avg_customer_ltv
FROM
	segment_values
GROUP BY
	customer_segment
ORDER BY
	customer_segment DESC