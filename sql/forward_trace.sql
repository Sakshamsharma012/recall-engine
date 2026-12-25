WITH RECURSIVE walk(lot_id, path, uncertain) AS (
    SELECT lot_id, ARRAY[lot_id], false
    FROM lots
    WHERE lot_id = 'B17'

    UNION ALL

    SELECT edge.output_lot,
           array_append(walk.path, edge.output_lot),
           walk.uncertain OR edge.uncertain
    FROM walk
    JOIN trace_edges AS edge ON edge.input_lot = walk.lot_id
    WHERE NOT (edge.output_lot = ANY(walk.path))
)
SELECT s.shipment_id,
       s.customer,
       array_to_string(w.path, ' -> ') AS lot_path,
       CASE WHEN w.uncertain THEN 'needs_review'
            ELSE 'confirmed'
       END AS status
FROM walk AS w
JOIN shipment_items AS i ON i.lot_id = w.lot_id
JOIN shipments AS s ON s.shipment_id = i.shipment_id
ORDER BY s.shipment_id, lot_path;