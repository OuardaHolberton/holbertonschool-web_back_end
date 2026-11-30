-- Lists Glam rock bands ranked by their longevity

-- Compute the lifespan up to 2024 for bands still active
SELECT band_name, IFNULL(split, 2024) - formed AS lifespan
FROM metal_bands
WHERE style LIKE '%Glam rock%'
ORDER BY lifespan DESC;
