CREATE TABLE lots (
    lot_id TEXT PRIMARY KEY,
    sku TEXT NOT NULL,
    created_step INTEGER NOT NULL UNIQUE
);

CREATE TABLE input_slots (
    output_lot TEXT NOT NULL REFERENCES lots(lot_id),
    slot_no INTEGER NOT NULL CHECK (slot_no > 0),
    expected_sku TEXT NOT NULL,
    PRIMARY KEY (output_lot, slot_no)
);

CREATE TABLE scans (
    scan_id TEXT PRIMARY KEY,
    output_lot TEXT NOT NULL,
    slot_no INTEGER NOT NULL,
    input_lot TEXT NOT NULL REFERENCES lots(lot_id),
    UNIQUE (output_lot, slot_no),
    FOREIGN KEY (output_lot, slot_no)
        REFERENCES input_slots(output_lot, slot_no)
);

CREATE TABLE shipments (
    shipment_id TEXT PRIMARY KEY,
    customer TEXT NOT NULL
);

CREATE TABLE shipment_items (
    shipment_id TEXT NOT NULL REFERENCES shipments(shipment_id),
    lot_id TEXT NOT NULL REFERENCES lots(lot_id),
    PRIMARY KEY (shipment_id, lot_id)
);

CREATE INDEX scans_by_input ON scans(input_lot);
CREATE INDEX shipment_items_by_lot ON shipment_items(lot_id);
CREATE INDEX lots_by_sku_step ON lots(sku, created_step);

CREATE VIEW missing_slots AS
SELECT p.output_lot, p.slot_no, p.expected_sku
FROM input_slots p
LEFT JOIN scans s
  ON s.output_lot = p.output_lot AND s.slot_no = p.slot_no
WHERE s.scan_id IS NULL;

CREATE VIEW trace_edges AS
SELECT input_lot, output_lot, false AS uncertain, scan_id AS evidence
FROM scans

UNION ALL

SELECT candidate.lot_id, gap.output_lot, true,
       'Missing scan at ' || gap.output_lot || ', slot ' || gap.slot_no
FROM missing_slots gap
JOIN lots product ON product.lot_id = gap.output_lot
JOIN lots candidate
  ON candidate.sku = gap.expected_sku
 AND candidate.created_step < product.created_step;