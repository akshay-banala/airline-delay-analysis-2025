
-- 1. Airport traffic volume

SELECT
    Origin AS Airport,
    COUNT(*) AS Total_Departures,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM airline_flights),
        2
    ) AS Share_Of_All_Flights
FROM airline_flights
GROUP BY Origin
ORDER BY Total_Departures DESC
LIMIT 15;


-- 2. Combined airport performance KPIs
-- Minimum threshold: 10,000 scheduled flights

SELECT
    Origin AS Airport,
    COUNT(*) AS Total_Flights,

    ROUND(AVG(DepDelay), 2)
        AS Avg_Departure_Delay,

    ROUND(
        100.0 * SUM(
            CASE WHEN DepDel15 = 1
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(DepDel15), 0),
        2
    ) AS Departure_Delay_Rate,

    SUM(CASE WHEN Cancelled = 1
             THEN 1 ELSE 0 END)
        AS Cancelled_Flights,

    ROUND(
        100.0 * SUM(
            CASE WHEN Cancelled = 1
                 THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS Cancellation_Rate

FROM airline_flights
GROUP BY Origin
HAVING COUNT(*) >= 10000
ORDER BY Total_Flights DESC;
