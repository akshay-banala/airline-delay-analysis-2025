

-- Calculate the contribution of each reported delay cause

WITH Delay_Causes AS (
    SELECT 'Carrier' AS Delay_Cause,
           SUM(CarrierDelay) AS Total_Minutes
    FROM airline_flights

    UNION ALL

    SELECT 'Weather',
           SUM(WeatherDelay)
    FROM airline_flights

    UNION ALL

    SELECT 'NAS',
           SUM(NASDelay)
    FROM airline_flights

    UNION ALL

    SELECT 'Security',
           SUM(SecurityDelay)
    FROM airline_flights

    UNION ALL

    SELECT 'Late Aircraft',
           SUM(LateAircraftDelay)
    FROM airline_flights
)

SELECT
    Delay_Cause,
    ROUND(Total_Minutes, 0) AS Total_Delay_Minutes,

    ROUND(
        100.0 * Total_Minutes /
        SUM(Total_Minutes) OVER (),
        2
    ) AS Percentage_Of_Total

FROM Delay_Causes
ORDER BY Total_Delay_Minutes DESC;
