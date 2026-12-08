-- 1. Remove clean table if exists 
drop table if exists clean_safety_incidents;
-- 2. Create a clean table with the select data
create table clean_safety_incidents as
select
	-- convert text date to real date format 
	cast ("Data" as date) as incident_date,
	
	-- standardize coluns name
	
	Trim("Countries") as country,
	Trim("Local") as plant_local,
	Trim("Industry Sector") as industry_sector,
	Trim("Accident Level") as actual_severity,
	Trim("Potential Accident Level") as potential_severity,
	
	-- standardize the genre and employment type
	
	case
		when "Genre" = 'Male' then 'Male'
		when "Genre" = 'Female' then 'Female'
		else 'Not Informed'
	end as gender,
	
	case
		when "Employee or Third Party" = 'Employee' then 'Direct Employee'
		when "Employee or Third Party" like 'Third Party%' then 'Third Party (Contractor)'
		else 'Other'
	end as employment_type,
	
	-- Resolve empty line in critical risck
	
	coalesce(nullif(trim("Critical Risk"),''),'Not Specified') as critical_risk,
	
	-- Estimated absence days and finincial cost per Accident Level
	
	case "Accident Level"
		when 'I' then 0
		when 'II' then 3
		when 'III' then 15
		when 'IV' then 45
		when 'V' then 120
		when 'VI' then 365
		else 0
	end as estimated_absence_days,
	
	case "Accident Level"
		when 'I' then 500
		when 'II' then 2500
		when 'III' then 12000
		when 'IV' then 40000
		when 'V' then 150000
		when 'VI' then 500000
		else 0
	end estimated_financial_cost_usd,
	
	"Description" as incident_description

from safety_raw
where "Data" is not null;

-- 3. Resulting check from the cleaning table

select * from clean_safety_incidents limit 15;