



-- 1. Verify database schema

PRAGMA table_info(airline_flights);


-- 2. Validate dataset size and coverage

SELECT
    COUNT(*) AS Total_Flights,
    COUNT(DISTINCT Reporting_Airline) AS Total_Airlines,
    COUNT(DISTINCT Origin) AS Total_Origin_Airports,
    COUNT(DISTINCT Origin || '-' || Dest) AS Total_Routes,

    SUM(
        CASE WHEN Origin IS NULL OR Dest IS NULL
             THEN 1 ELSE 0 END
    ) AS Missing_Route_Records,

    MIN(FlightDate) AS First_Date,
    MAX(FlightDate) AS Last_Date

FROM airline_flights;


-- 3. Validate arrival eligibility values

SELECT
    ValidArrival,
    COUNT(*) AS Total_Records
FROM airline_flights
GROUP BY ValidArrival;


-- 4. Validate flight status distribution

SELECT
    FlightStatus,
    COUNT(*) AS Total_Flights,

    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM airline_flights),
        2
    ) AS Percentage

FROM airline_flights
GROUP BY FlightStatus
ORDER BY Total_Flights DESC;
