-- 1. Flight volume by airline

SELECT
    Reporting_Airline,
    COUNT(*) AS Total_Flights
FROM airline_flights
GROUP BY Reporting_Airline
ORDER BY Total_Flights DESC;


-- 2. Combined airline performance KPIs

SELECT
    Reporting_Airline,
    COUNT(*) AS Total_Flights,

    SUM(CASE WHEN ValidArrival = 'True'
             THEN 1 ELSE 0 END) AS Valid_Arrivals,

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

    SUM(CASE WHEN Cancelled = 1
             THEN 1 ELSE 0 END) AS Cancelled_Flights,

    ROUND(
        100.0 * SUM(
            CASE WHEN Cancelled = 1
                 THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS Cancellation_Rate

FROM airline_flights
GROUP BY Reporting_Airline
ORDER BY On_Time_Rate DESC;
