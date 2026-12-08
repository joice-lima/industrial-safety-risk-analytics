with monthly_cost as (
	select
		date_trunc ('month', incident_date)::date as incident_month,
		count(*) as total_incidents,
		sum(estimated_financial_cost_usd) as monthly_cost_usd
	from clean_safety_incidents
	group by 1 
)
select 
	incident_month,
	total_incidents,
	monthly_cost_usd,
	lag(monthly_cost_usd, 1) over (order by incident_month) as prev_month_cost_usd,
	round(
		((monthly_cost_usd - lag (monthly_cost_usd, 1) over (order by incident_month asc)) * 100.0)
		/ nullif(lag(monthly_cost_usd, 1) over (order by incident_month asc), 0),
	2) as mon_variation_pct
from monthly_cost
order by incident_month asc;