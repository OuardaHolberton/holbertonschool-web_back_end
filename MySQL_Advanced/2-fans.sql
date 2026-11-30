-- Ranks country origins of bands by their number of fans

-- Sum the fans of each origin, from the highest to the lowest
SELECT origin, SUM(fans) AS nb_fans
FROM metal_bands
GROUP BY origin
ORDER BY nb_fans DESC;
