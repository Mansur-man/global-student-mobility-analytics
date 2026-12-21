Select *
From country_gdp_clean;

Select *
From outbound_students_clean;

-- create table for Country GDP
Create Table country_gdp_clean_stagging
Like country_gdp_clean;

Select *
From country_gdp_clean_stagging;

Insert country_gdp_clean_stagging
Select *
From country_gdp_clean;


-- Create table for Outbound students 
Create Table outbound_students_clean_stagging
Like outbound_students_clean;

Select *
From outbound_students_clean_stagging;

Insert outbound_students_clean_stagging
Select *
From outbound_students_clean;

-- checking for duplicate for country gdp

Select *,
Row_Number() Over(
Partition by country_name, country_code, `year`, gdp_per_capita) As row_num
From country_gdp_clean_stagging;

With Countrygdp_cte As 
(Select *,
Row_Number() Over(
Partition by country_name, country_code, `year`, gdp_per_capita) As row_num
From country_gdp_clean_stagging
)
Select *
From Countrygdp_cte
Where row_num > 1;

-- checking for duplicate for outbound students

Select *,
Row_Number() Over(
Partition by indicatorID, country_code, `year`, outbound_students) As row_num
From outbound_students_clean_stagging;

With outboundstu_cte As 
(Select *,
Row_Number() Over(
Partition by indicatorID, country_code, `year`, outbound_students) As row_num
From outbound_students_clean_stagging
)
Select *
From outboundstu_cte
Where row_num > 1;

-- checking for Null values

Select *
From country_gdp_clean_stagging
Where country_name Is Null
Or country_code Is Null 
Or `year` Is Null 
Or gdp_per_capita Is Null 
;



Select *
From outbound_students_clean_stagging
Where indicatorId Is Null
or country_code Is Null
or `year` Is Null
or outbound_students Is Null
;


-- Dropping columns

Alter Table country_gdp_clean_stagging
Drop column row_num;

Select *
From outbound_students_clean_stagging
;

-- Ghana's 10-years outbound student trend

Select *
From (
Select *
From outbound_students_clean_stagging
Where country_code = 'GHA'
Order by country_code desc limit 10
) As Ghana_10
Order by `year` ASC;


-- Year on YEar comparison between Ghana, Nigeria and Kenya

With peer_trends As (
	Select country_code, `year`, outbound_students, LAG(outbound_students) Over(
    Partition by country_code Order by `year` ASC) As prev_year_student
    From outbound_students_clean_stagging
    Where country_code In ('GHA', 'NGA', 'KEN')
    )
    Select country_code, `year`, outbound_students, prev_year_student,
    ROUND(
			((outbound_students - prev_year_student) / prev_year_student) * 100,
            2
            ) As yoy_growth_pct
		From peer_trends
        Order by country_code, `year` ASC;

Select Max(`year`) As latest_year
From outbound_students_clean_stagging;

Select *
From country_gdp_clean_stagging;

-- Joining the two tables together 

Select gdp.country_name, 
outbound.country_code, 
outbound.`year`, 
outbound.outbound_students, 
gdp.gdp_per_capita
From outbound_students_clean_stagging As Outbound
Inner Join country_gdp_clean_stagging As gdp
On outbound.country_code = gdp.country_code
And outbound.`year` = gdp.`year`
Where outbound.`year` = 2024
    And gdp.country_name Not Like '%income%'
    And gdp.country_name Not Like '%world%'
    And gdp.country_name Not Like '%Africa%'
	And gdp.country_name Not Like '%Europe%'
    And gdp.country_name Not Like '%Asia%'
    And gdp.country_name Not Like '%America%'
    And gdp.country_name Not Like '%IDA%'
    And gdp.country_name Not Like '%IBRD%'
    And gdp.country_name Not Like '%Dividend%'
    And gdp.country_name Not Like '%OECD%'
Order by outbound.outbound_students Desc
Limit 15;

Select outbound.`year`, count(*) As countries_with_data
From outbound_students_clean_stagging As outbound
Inner Join country_gdp_clean_stagging As gdp
	On outbound.country_code = gdp.country_code
    And outbound.`year` = gdp.`year`
Where outbound.`year` >= 2020
Group by outbound.`year`
Order by outbound.`year` Desc;

-- Income Tier Analysis

With country_tiers As (
Select 
	gdp.country_name,
    outbound.country_code,
    outbound.`year`,
    outbound.outbound_students,
    gdp.gdp_per_capita,
    case
		When gdp.gdp_per_capita < 1145 Then '1. Low Income'
        When gdp.gdp_per_capita between 1145 and 4515 Then '2. Lower Middle Income'
        When gdp.gdp_per_capita between 4515 and 14005 Then '3. Upper Middle Income'
        When gdp.gdp_per_capita >14005 Then '4. High Income'
        Else 'Unclassified'
	End As Income_tier
From outbound_students_clean_stagging As Outbound
Inner join country_gdp_clean_stagging As gdp
	On outbound.country_code = gdp.country_code
    And outbound.`year` = gdp.`year`
    Where outbound.`year` = 2024
    And gdp.gdp_per_capita Is Not Null
    And gdp.gdp_per_capita Not like '%Income%'
    And gdp.gdp_per_capita Not like '%World%'
    And gdp.gdp_per_capita Not like '%Africa%'
    And gdp.gdp_per_capita Not Like '%Europe%'
    And gdp.gdp_per_capita Not Like '%Asia%'
    And gdp.gdp_per_capita Not like '%America%'
    And gdp.gdp_per_capita Not like '%IDA%'
    And gdp.gdp_per_capita Not like '%IBRD%'
    And gdp.gdp_per_capita Not like '%dividend%'
    And gdp.gdp_per_capita Not like '%OECD%'
)
Select income_tier,
	Count(*) As total_countries,
    Sum(outbound_students) As Total_outbound_Students,
    Round(Avg(outbound_students), 0) As avg_Students_per_country
From Country_tiers
Group By Income_tier
Order by income_tier Asc;
    

CREATE OR REPLACE VIEW vw_mobility_master AS
SELECT 
    gdp.country_name,
    outbound.country_code,
    outbound.`year`,
    outbound.outbound_students,
    gdp.gdp_per_capita,
    CASE 
        WHEN gdp.gdp_per_capita < 1145 THEN '1. Low Income'
        WHEN gdp.gdp_per_capita BETWEEN 1145 AND 4515 THEN '2. Lower-Middle Income'
        WHEN gdp.gdp_per_capita BETWEEN 4516 AND 14005 THEN '3. Upper-Middle Income'
        WHEN gdp.gdp_per_capita > 14005 THEN '4. High Income'
        ELSE 'Unclassified'
    END AS income_tier
FROM outbound_students_clean_stagging AS outbound
INNER JOIN country_gdp_clean_stagging AS gdp
    ON outbound.country_code = gdp.country_code
    AND outbound.`year` = gdp.`year`
WHERE outbound.`year` <= 2024
  AND gdp.gdp_per_capita IS NOT NULL
  AND gdp.country_name NOT LIKE '%income%'
  AND gdp.country_name NOT LIKE '%World%'
  AND gdp.country_name NOT LIKE '%Africa%'
  AND gdp.country_name NOT LIKE '%Europe%'
  AND gdp.country_name NOT LIKE '%Asia%'
  AND gdp.country_name NOT LIKE '%America%'
  AND gdp.country_name NOT LIKE '%IDA%'
  AND gdp.country_name NOT LIKE '%IBRD%'
  AND gdp.country_name NOT LIKE '%dividend%'
  AND gdp.country_name NOT LIKE '%OECD%'
  ;
  
  
  Select *
  From vw_mobility_master;


