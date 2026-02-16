-- public.cohort_analysis source
DROP VIEW cohort_analysis ;
CREATE VIEW cohort_analysis AS (
	WITH customer_revenue AS (
		SELECT
			s.customerkey,
			s.orderdate,
			SUM(s.quantity::double PRECISION * s.netprice / s.exchangerate) AS total_net_revenue,
			COUNT(*) AS num_orders
			-- COUNT(*) je brzi od COUNT(kolona) zbog null vrednosti
		FROM
			sales s
		GROUP BY
			s.customerkey,
			s.orderdate
	)
	SELECT
		cr.customerkey,
		cr.orderdate,
		cr.total_net_revenue,
		cr.num_orders,
		c.countryfull,
		c.age,
		TRIM(c.givenname) || ' ' || TRIM(c.surname) AS cleaned_name,
		MIN(cr.orderdate) OVER (
			PARTITION BY cr.customerkey
		) AS first_purchase_date,
		EXTRACT(YEAR FROM MIN(cr.orderdate) OVER (PARTITION BY cr.customerkey)) AS cohort_year
	FROM
		customer_revenue cr
	INNER JOIN customer c ON
		cr.customerkey = c.customerkey
)