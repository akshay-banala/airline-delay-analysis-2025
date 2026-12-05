

-- 1. Monthly performance analysis

SELECT
    Month,
    COUNT(*) AS Total_Flights,

    ROUND(
        100.0 * SUM(
            CASE WHEN ValidArrival = 'True'
                      AND ArrDel15 = 0
                 THEN 1 ELSE 0 END
        ) / NULLIF(SUM(
            CASE WHEN ValidArrival = 'True'
                 THEN 1 ELSE 0 END
        ), 0), 2
    ) AS On_Time_Rate,

    ROUND(
        AVG(CASE WHEN ValidArrival = 'True'
                 THEN ArrDelay END), 2
    ) AS Avg_Arrival_Delay,

    ROUND(
        100.0 * SUM(
            CASE WHEN Cancelled = 1
                 THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS Cancellation_Rate

FROM airline_flights
GROUP BY Month
ORDER BY Month;


-- 2. Hourly departure delay analysis

SELECT
    Departure_Hour,
    COUNT(*) AS Total_Flights,

    ROUND(AVG(DepDelay), 2)
        AS Avg_Departure_Delay,

    ROUND(
        100.0 * SUM(
            CASE WHEN DepDel15 = 1
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(DepDel15), 0),
        2
    ) AS Departure_Delay_Rate

FROM airline_flights
WHERE Departure_Hour IS NOT NULL
GROUP BY Departure_Hour
ORDER BY Departure_Hour;
