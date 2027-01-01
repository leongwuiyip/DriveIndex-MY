BEGIN;

--Testing inserting a maker
INSERT INTO makers (maker_name) VALUES ('BYD');

--Testing inserting a model linked to the maker
INSERT INTO maker_models (maker_id, model_name) VALUES ((SELECT maker_id FROM makers WHERE maker_name = 'BYD'), 'Seal');

--Inserting a type of vehicle, a fuel type and a registration state
INSERT INTO vehicle_types (type_name) VALUES ('motokar');

INSERT INTO fuel_types (fuel_name) VALUES ('electric');

INSERT INTO registration_states (state_name) VALUES ('Rakan Niaga');

INSERT INTO registrations (date_reg, type_id, maker_model_id, colour, fuel_id, reg_state_id, source)
    VALUES ('2025-01-01', (SELECT type_id FROM vehicle_types WHERE type_name = 'motokar'),
    (SELECT q.maker_model_id FROM maker_models q INNER JOIN makers p ON q.maker_id = p.maker_id WHERE q.model_name = 'Seal' and p.maker_name = 'BYD'),
    'White',
    (SELECT fuel_id FROM fuel_types WHERE fuel_name = 'electric'), (SELECT state_id FROM registration_states WHERE state_name = 'Rakan Niaga'), 'schema_verification');

--Verify that a record is successfully stored
SELECT r.reg_id, r.date_reg, t.type_name, m.maker_name, mm.model_name, r.colour, f.fuel_name, rs.state_name, r.source
FROM registrations r INNER JOIN vehicle_types t ON r.type_id = t.type_id
    INNER JOIN (maker_models mm INNER JOIN makers m ON mm.maker_id = m.maker_id) ON r.maker_model_id = mm.maker_model_id
    INNER JOIN fuel_types f ON r.fuel_id = f.fuel_id
    INNER JOIN registration_states rs ON r.reg_state_id = rs.state_id
WHERE r.source = 'schema_verification';

--Expected result: One complete fixture row

--Duplicate Maker: Inserting the same maker
SAVEPOINT checkpoint;

INSERT INTO makers (maker_name) VALUES ('BYD');

--Expected result: Error naming makers_uq

ROLLBACK TO SAVEPOINT checkpoint;

--Duplicate Model: Inserting same model twice under the same maker
SAVEPOINT checkpoint;

INSERT INTO maker_models (maker_id, model_name) VALUES ((SELECT maker_id FROM makers WHERE maker_name = 'BYD'), 'Seal');

--Expected result: Error naming maker_model_uq

ROLLBACK TO SAVEPOINT checkpoint;

--Duplicate Model: Insert the same model name under different makers
INSERT INTO makers (maker_name) VALUES ('Toyota');
INSERT INTO maker_models (maker_id, model_name) VALUES ((SELECT maker_id FROM makers WHERE maker_name = 'Toyota'), 'Seal');

SELECT m.maker_name, mm.model_name
FROM maker_models mm
JOIN makers m ON mm.maker_id = m.maker_id
WHERE mm.model_name = 'Seal'
  AND m.maker_name IN ('BYD', 'Toyota');
--Expected result: Two maker-model rows

--Invalid Model Reference: Reference a model ID that doesn't exist
SAVEPOINT checkpoint;

INSERT INTO registrations (date_reg, type_id, maker_model_id, colour, fuel_id, reg_state_id, source)
    VALUES ('2025-01-01', (SELECT type_id FROM vehicle_types WHERE type_name = 'motokar'),
    50,
    'White',
    (SELECT fuel_id FROM fuel_types WHERE fuel_name = 'electric'), (SELECT state_id FROM registration_states WHERE state_name = 'Rakan Niaga'), 'schema_verification');

ROLLBACK TO SAVEPOINT checkpoint;

--Missing Registration Date: Insert a registration without a date
SAVEPOINT checkpoint;

INSERT INTO registrations (type_id, maker_model_id, colour, fuel_id, reg_state_id, source)
    VALUES ((SELECT type_id FROM vehicle_types WHERE type_name = 'motokar'),
    (SELECT q.maker_model_id FROM maker_models q INNER JOIN makers p ON q.maker_id = p.maker_id WHERE q.model_name = 'Seal' and p.maker_name = 'Toyota'),
    'white',
    (SELECT fuel_id FROM fuel_types WHERE fuel_name = 'electric'), (SELECT state_id FROM registration_states WHERE state_name = 'Rakan Niaga'), 'schema_verification');

ROLLBACK TO SAVEPOINT checkpoint;

--Test 6: Insert two registrations with identical attributes
INSERT INTO registrations (date_reg, type_id, maker_model_id, colour, fuel_id, reg_state_id, source)
    VALUES ('2025-01-01', (SELECT type_id FROM vehicle_types WHERE type_name = 'motokar'),
    (SELECT q.maker_model_id FROM maker_models q INNER JOIN makers p ON q.maker_id = p.maker_id WHERE q.model_name = 'Seal' and p.maker_name = 'BYD'),
    'White',
    (SELECT fuel_id FROM fuel_types WHERE fuel_name = 'electric'), (SELECT state_id FROM registration_states WHERE state_name = 'Rakan Niaga'), 'schema_verification');

SELECT
    COUNT(*) AS registration_count,
    COUNT(DISTINCT reg_id) AS distinct_registration_ids
FROM registrations
WHERE source = 'schema_verification';

--Expected Results: registration_count = 2, distinct IDs = 2

ROLLBACK;