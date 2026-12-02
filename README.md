***DVD Rental Business Analysis***



**Project Overview**



A business intelligence project analysing the DVD Rental sample database using PostgreSQL and Power BI.





**Project Objectives**



* Explore a relational PostgreSQL database using SQL queries in pgAdmin to understand the database layout and determine the relevant tables and relationships for further analysis.
* Use SQL queries to analyse performance metrics like revenue and rentals across different time periods, customer acquisition and value, individual store/film/category performance, etc.
* Create a relational data model in PowerBI with the relevant tables imported from pgAdmin, as well as created views, and create a date dimension so that date slicers can be used in the PowerBI dashboard.
* Create relevant measures with DAX eg. new customers, existing customers, top performing film, total revenue, etc.
* Create a Performance Overview and Product Analysis level dashboard including a variety of relevant visuals to express trends in key metrics and important KPIs. Dashboards should be focussed on answering the key business questions decided on in the prior SQL analysis stage.
* Write a brief report on the findings from these dashboards and determine some recommended business actions based on these findings.
* Comprehensively document project to showcase learnings and publish to GitHub.





**Tools \& Technologies**



\- PostgreSQL

\- pgAdmin 4

\- SQL

\- Power BI Desktop

\- DAX

\- Git and GitHub





**SQL Analysis**



\[Data\_Exploration](SQL/01\_data\_exploration.sql)

\[Customer\_analysis](SQL/02\_customer\_analysis.sql)

\[Revenue\_Analysis](SQL/03\_revenue\_analysis.sql)

\[Film\_Category\_Store\_Analysis](SQL/04\_film\_category\_store\_analysis.sql)

\[Views](SQL/05\_views.sql)





**Database \& Data Model**



Data Model:



!\[Data Model](Screenshots/Data\_Model.png)





**DAX Measures**

\[DAX Documentation](Documentation/Dax\_measures.md)





**Power BI Dashboards**



Performance Overview:



!\[Performance Overview](Screenshots/Performance\_OverView\_Dashboard.png)



Product Analysis:



!\[Product Analysis](Screenshots/Product\_Analysis\_Dashboard.png)





**Business Findings**

\[Project Findings](Documentation/Project\_Findings.md)





**PowerBI Project**



\[PowerBI Project](PowerBI/dvdrental-dashboard.pbip)





**Repository Structure**



**SQL:** SQL scripts covering database exploration, customer analysis, revenue analysis, film/category/store analysis and SQL views.





**PowerBI:** The Power BI Project (PBIP), containing the report definitions, visual configurations, semantic model, table definitions and relationships.





**Documentation:** Written explanations of DAX measures and the business findings and recommendations.





**Screenshots:** Visual examples of the data model and both completed Power BI dashboard pages.





dvd-rental-business-analysis/

│

├── README.md

│

├── SQL/

│   ├── 01\_data\_exploration.sql

│   ├── 02\_customer\_analysis.sql

│   ├── 03\_revenue\_analysis.sql

│   ├── 04\_film\_category\_store\_analysis.sql

│   └── 05\_views.sql

│

├── PowerBI/

│   ├── .gitignore

│   ├── dvdrental-dashboard.pbip

│   │

│   ├── dvdrental-dashboard.Report/

│   │   ├── .platform

│   │   ├── definition.pbir

│   │   ├── definition/

│   │   │   ├── report.json

│   │   │   ├── pages/

│   │   │   │   ├── pages.json

│   │   │   │   └── \[Page folders and visual definitions]

│   │   │   └── version.json

│   │   └── StaticResources/

│   │       ├── RegisteredResources/

│   │       └── SharedResources/

│   │

│   └── dvdrental-dashboard.SemanticModel/

│       ├── .platform

│       ├── definition.pbism

│       ├── diagramLayout.json

│       └── definition/

│           ├── database.tmdl

│           ├── model.tmdl

│           ├── relationships.tmdl

│           ├── cultures/

│           └── tables/

│               ├── DimDate.tmdl

│               ├── public category.tmdl

│               ├── public customer.tmdl

│               ├── public film.tmdl

│               ├── public film\_category.tmdl

│               ├── public first\_rental.tmdl

│               ├── public inventory.tmdl

│               ├── public payment.tmdl

│               ├── public rental.tmdl

│               └── public store.tmdl

│

├── Documentation/

│   ├── Dax\_measures.md

│   └── Project\_Findings.md

│

└── Screenshots/

&#x20;   ├── Data-Model.png

&#x20;   ├── Performance\_OverView\_Dashboard.png

&#x20;   └── Product\_Analysis\_Dashboard.png



