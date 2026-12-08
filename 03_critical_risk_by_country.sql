with risk_cost_by_country as (
	select 
		country,
		critical_risk,
		count(*) as total_incidents,
		sum(estimated_financial_cost_usd) as total_cost_usd
	from clean_safety_incidents
	where critical_risk != 'Not Specified'
	group by country, critical_risk 
),

ranked_risks as (
	select 
		country,
		critical_risk,
		total_incidents,
		total_cost_usd,
		dense_rank() over(
			partition by country
			order by total_cost_usd desc
		) as risk_rank
	from risk_cost_by_country		
)

select
	country,
	risk_rank,
	critical_risk,
	total_incidents,
	total_cost_usd
from ranked_risks
where risk_rank <= 3
order by country asc, risk_rank asc;
