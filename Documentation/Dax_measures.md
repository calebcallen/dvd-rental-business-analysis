***Total Revenue***



**Business Question:** How much revenue was earned over a specific period?



**Function:** Sums the payment amounts from the payment table. 



**Dax:**



Total Revenue = 

SUM('public payment'\[amount])







***Total Rentals***



**Business Question:** How many rentals were made over a specific period?



**Function:** Counts the number of distinct rental ids in the rental table.



**DAX:**



Total Rentals = 

DISTINCTCOUNT('public rental'\[rental\_id])







***Top Store***



**Business Question:** Which store performed the best?



**Function:** Compares the stores by total revenue and selects the top store.



**DAX:**



Top Store = 

VAR StoreRanking =

&#x20;   TOPN(

&#x20;       1,

&#x20;       ADDCOLUMNS(

&#x20;           VALUES('public store'\[store\_id]),

&#x20;           "StoreRevenue", \[Total Revenue]

&#x20;       ),

&#x20;       \[StoreRevenue], DESC,

&#x20;       'public store'\[store\_id], ASC

&#x20;   )

RETURN

&#x20;   "Store " \&

&#x20;   CONCATENATEX(

&#x20;       StoreRanking,

&#x20;       'public store'\[store\_id],

&#x20;       ", "

&#x20;   )







***Top Film***



**Business Question:** Which film performed the best?



**Function:** Compares the film titles by total revenue and selects the top film.



**DAX:**



Top Film = 

VAR FilmRanking =

&#x20;   TOPN(

&#x20;       1,

&#x20;       ADDCOLUMNS(

&#x20;           VALUES('public film'\[title]),

&#x20;           "FilmRevenue", \[Total Revenue]

&#x20;       ),

&#x20;       \[FilmRevenue], DESC,

&#x20;       'public film'\[title], ASC

&#x20;   )

RETURN

&#x20;   CONCATENATEX(

&#x20;       FilmRanking,

&#x20;       'public film'\[title],

&#x20;       ", "

&#x20;   )







***Top Category***



**Business Question:** Which film category performed the best?



**Function:** Compares the film categories by total revenue and selects the top category.



**DAX:**



Top Category = 

VAR CategoryRanking =

&#x20;   TOPN(

&#x20;       1,

&#x20;       ADDCOLUMNS(

&#x20;           VALUES('public category'\[name]),

&#x20;           "CategoryRevenue", \[Total Revenue]

&#x20;       ),

&#x20;       \[CategoryRevenue], DESC,

&#x20;       'public category'\[name], ASC

&#x20;   )

RETURN

&#x20;   CONCATENATEX(

&#x20;       CategoryRanking,

&#x20;       'public category'\[name],

&#x20;       ", "

&#x20;   )







***New Customers***



**Business Question:** How many new customers were gained over a specific period?



**Function:** Calculates the number of customers who's first rental occurs during the selected time period.



**DAX:**



New Customers = 

VAR StartDate =

&#x20;   MIN('DimDate'\[Date])

VAR EndDate =

&#x20;   MAX('DimDate'\[Date])

RETURN

&#x20;   COUNTROWS(

&#x20;       FILTER(

&#x20;           VALUES('public rental'\[customer\_id]),

&#x20;           VAR FirstRentalDate =

&#x20;               LOOKUPVALUE(

&#x20;                   'public first\_rental'\[first\_rental\_date],

&#x20;                   'public first\_rental'\[customer\_id],

&#x20;                   'public rental'\[customer\_id]

&#x20;               )

&#x20;           RETURN

&#x20;               FirstRentalDate >= StartDate

&#x20;                   \&\& FirstRentalDate < EndDate + 1

&#x20;       )

&#x20;   )







***Existing Customers***



**Business Question:** How many existing customers rented over a specific period?



**Function:** Calculates how many customers who's first rental occurs before the selected time period, rented during the selected time period.



**DAX:** 



Existing Customers = 

VAR StartDate =

&#x20;   MIN('DimDate'\[Date])

RETURN

&#x20;   COUNTROWS(

&#x20;       FILTER(

&#x20;           VALUES('public rental'\[customer\_id]),

&#x20;           VAR FirstRentalDate =

&#x20;               LOOKUPVALUE(

&#x20;                   'public first\_rental'\[first\_rental\_date],

&#x20;                   'public first\_rental'\[customer\_id],

&#x20;                   'public rental'\[customer\_id]

&#x20;               )

&#x20;           RETURN

&#x20;               FirstRentalDate < StartDate

&#x20;       )

&#x20;   )



