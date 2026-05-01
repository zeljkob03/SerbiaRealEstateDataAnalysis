select *
from dbo.apartmentsdata

-- Creates a view with the Top 10 most expensive listings by price
create view Top10Locations as
select top 10 location, city,  price
from apartmentsdata
order by price desc



-- Creates a view with listings only from Belgrade and Novi Sad, ordered by price per square meter
create view BelgradeNoviSad as
select city, location, square_price, title
from apartmentsdata
where city in ('Beograd', 'Novi Sad')


-- Creates a view with average price and number of ads per city (only cities with at least 50 ads)
create view AVGbyCity as
select city, avg(price) as AvgPrice, count(*) as NumberOfADs
from apartmentsdata
group by city
having count(*) >= 50



-- Creates a view with the Top 5 cities by average price (only cities with at least 50 ads)
create view Top5byAVG as
select TOP 5 city, avg(price) as AvgPrice
from apartmentsdata
group by city
having count(*) >= 50



-- Creates a view with the most expensive listing in each city
create view TopCities as
select city, max (price) as MostExpensive
from apartmentsdata
group by city




-- Finds the lowest price per square meter in each city (only cities with at least 50 ads)
With LowestPriceByCity as
( select city, min(square_price) as MinSquarePrice
  from apartmentsdata
  group by city
  having count(*) >= 50
  )
select city, MinSquarePrice
from lowestpricebycity
order by minsquareprice desc



-- Creates a view with city-level statistics: average price per square meter, max price, min price, and number of listings
create view CityStats as
select city, avg(square_price) as AvgSquarePrice, max(price) as MaxPrice, min(price) as MinPrice, Count(*) as NumberOfListings
from apartmentsdata
group by city
having count(*) >= 20


