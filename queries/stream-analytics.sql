Get-Clipboard -Raw | Set-Content queries\stream-analytics.sql -Encoding UTF8
WITH WindowAggregations AS
(
    SELECT
        location,
        System.Timestamp() AS windowEnd,
        AVG(iceThickness) AS avgIceThickness,
        MIN(iceThickness) AS minIceThickness,
        MAX(iceThickness) AS maxIceThickness,
        AVG(surfaceTemperature) AS avgSurfaceTemperature,
        MIN(surfaceTemperature) AS minSurfaceTemperature,
        MAX(surfaceTemperature) AS maxSurfaceTemperature,
        MAX(snowAccumulation) AS maxSnowAccumulation,
        AVG(externalTemperature) AS avgExternalTemperature,
        COUNT(*) AS readingCount
   FROM [rideau-bashiru-2026] TIMESTAMP BY [timestamp]
    GROUP BY
        location,
        TumblingWindow(minute, 5)
),
FinalResults AS
(
    SELECT
        CONCAT(
            location,
            '-',
            CAST(windowEnd AS nvarchar(max))
        ) AS id,
        location,
        windowEnd AS [timestamp],
        DATEADD(minute, -5, windowEnd) AS windowStart,
        windowEnd,
        avgIceThickness,
        minIceThickness,
        maxIceThickness,
        avgSurfaceTemperature,
        minSurfaceTemperature,
        maxSurfaceTemperature,
        maxSnowAccumulation,
        avgExternalTemperature,
        readingCount,
        CASE
            WHEN avgIceThickness >= 30
                 AND avgSurfaceTemperature <= -2
                THEN 'Safe'
            WHEN avgIceThickness >= 25
                 AND avgSurfaceTemperature <= 0
                THEN 'Caution'
            ELSE 'Unsafe'
        END AS safetyStatus
    FROM WindowAggregations
)

SELECT *
INTO [cosmos-output]
FROM FinalResults;

SELECT *
INTO [blob-output]
FROM FinalResults;