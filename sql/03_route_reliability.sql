

-- Compare routes with at least 1,000 scheduled flights

SELECT
    Origin,
    Dest,
    Origin || ' → ' || Dest AS Route,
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
GROUP BY Origin, Dest
HAVING COUNT(*) >= 1000
ORDER BY On_Time_Rate DESC;
