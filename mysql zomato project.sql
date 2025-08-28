#zomato_project – main restaurant data
#currency_conversion – for converting cost to USD
#calendar – created using SQL for date-based analysis


#The purpose of creating that column was to store restaurant opening dates in the proper format.
ALTER TABLE zomato_project ADD COLUMN calendar DATE;
UPDATE zomato_project
SET calendar = STR_TO_DATE(CONCAT(YEAR, '-', MONTH, '-', DAY), '%Y-%m-%d');
select * from calendar;



#I joined the data with conversion table to show cost in US dollars
SELECT RestaurantName, Currency, Average_Cost_for_two, Average_Cost_USD
FROM zomato_project
LIMIT 10;


#These queries are used to count how many restaurants offer online delivery and table booking, helping analyze service availability in the Zomato dataset.
SELECT Has_Online_delivery, COUNT(*) FROM zomato_project GROUP BY Has_Online_delivery;
SELECT Has_Table_booking, COUNT(*) FROM zomato_project GROUP BY Has_Table_booking;



#This query shows how many restaurants opened in each year and month based on the Year_Opening and Month_Opening columns.
SELECT
    Year_Opening AS opening_year,
    Month_Opening AS opening_month,
    COUNT(*) AS restaurant_count
FROM zomato_project
WHERE Year_Opening IS NOT NULL AND Month_Opening IS NOT NULL
GROUP BY opening_year, opening_month
ORDER BY opening_year, opening_month;




#This query is used to find the top 5 most common cuisines offered by restaurants in the Zomato dataset.
SELECT Cuisines, COUNT(*) 
FROM zomato_project 
GROUP BY Cuisines 
ORDER BY COUNT(*) DESC 
LIMIT 5;



#Conclusion
#Converted costs into USD – to compare prices globally
#Analyzed restaurant openings – to find trends by year and month
#Explored delivery and table booking options – to understand customer preferences
#Identified top-performing cities and popular cuisines







