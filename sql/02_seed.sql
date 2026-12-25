INSERT INTO lots VALUES
    ('B17', 'bearing', 1),
    ('B18', 'bearing', 2),
    ('H01', 'housing', 3),
    ('G01', 'gearbox', 4),
    ('G02', 'gearbox', 5),
    ('M01', 'machine', 6),
    ('M02', 'machine', 7),
    ('M03', 'machine', 8),
    ('M04', 'machine', 9);

INSERT INTO input_slots VALUES
    ('G01', 1, 'bearing'),
    ('G01', 2, 'housing'),
    ('G02', 1, 'bearing'),
    ('M01', 1, 'gearbox'),
    ('M02', 1, 'gearbox'),
    ('M03', 1, 'bearing'),
    ('M04', 1, 'bearing');

INSERT INTO scans VALUES
    ('SC01', 'G01', 1, 'B17'),
    ('SC02', 'G01', 2, 'H01'),
    ('SC03', 'G02', 1, 'B17'),
    ('SC04', 'M01', 1, 'G01'),
    ('SC05', 'M02', 1, 'G02'),
    ('SC06', 'M03', 1, 'B18');

INSERT INTO shipments VALUES
    ('S101', 'North Works'),
    ('S102', 'East Works'),
    ('S103', 'South Works'),
    ('S104', 'West Works');

INSERT INTO shipment_items VALUES
    ('S101', 'M01'),
    ('S102', 'M02'),
    ('S103', 'M03'),
    ('S104', 'M04');