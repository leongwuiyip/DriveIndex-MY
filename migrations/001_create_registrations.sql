-------------------------------
--CREATE TABLE registration
-------------------------------
CREATE TABLE registrations (
    reg_id          BIGINT GENERATED ALWAYS AS IDENTITY,
    date_reg        DATE NOT NULL,
    type_id         INTEGER,
    maker_model_id  INTEGER,
    colour          TEXT,
    fuel_id         INTEGER,
    reg_state_id    INTEGER,
    source          TEXT NOT NULL
);

COMMENT ON COLUMN registrations.reg_id IS
    'Registration ID';

COMMENT ON COLUMN registrations.date_reg IS
    'Date of registration';

COMMENT ON COLUMN registrations.type_id IS
    'ID for type of vehicle registered';

COMMENT ON COLUMN registrations.maker_model_id IS
    'ID for maker-model combination of vehicle registered';

COMMENT ON COLUMN registrations.colour IS
    'Colour of registered vehicle';

COMMENT ON COLUMN registrations.fuel_id IS
    'ID for fuel type of registered vehicle';

COMMENT ON COLUMN registrations.reg_state_id IS
    'ID for the state/channel where the vehicle is registered';

COMMENT ON COLUMN registrations.source IS
    'Source file of record';

ALTER TABLE registrations ADD CONSTRAINT registration_pk PRIMARY KEY(reg_id);

--vehicle_types
CREATE TABLE vehicle_types(
    type_id     INTEGER GENERATED ALWAYS AS IDENTITY,
    type_name   TEXT NOT NULL
);

COMMENT ON COLUMN vehicle_types.type_id IS
    'ID for type of vehicles registered';

COMMENT ON COLUMN vehicle_types.type_name IS
    'Name of type of vehicles registered';

ALTER TABLE vehicle_types ADD CONSTRAINT vehicle_types_pk PRIMARY KEY (type_id);

ALTER TABLE vehicle_types ADD CONSTRAINT vehicle_types_name_uq UNIQUE (type_name);

--makers
CREATE TABLE makers(
    maker_id    INTEGER GENERATED ALWAYS AS IDENTITY,
    maker_name  TEXT NOT NULL
);

COMMENT ON COLUMN makers.maker_id IS
    'ID for maker of vehicle';

COMMENT ON COLUMN makers.maker_name IS
    'Name of maker of vehicle';

ALTER TABLE makers ADD CONSTRAINT makers_pk PRIMARY KEY (maker_id);

ALTER TABLE makers ADD CONSTRAINT makers_uq UNIQUE (maker_name);

--maker_models
CREATE TABLE maker_models(
    maker_model_id  INTEGER GENERATED ALWAYS AS IDENTITY,
    maker_id        INTEGER NOT NULL,
    model_name      TEXT NOT NULL
);

COMMENT ON COLUMN maker_models.maker_model_id IS
    'ID for maker-model combination for registered vehicle';

COMMENT ON COLUMN maker_models.maker_id IS
    'ID for maker of vehicle';

COMMENT ON COLUMN maker_models.model_name IS
    'Name of model of registered vehicle';

ALTER TABLE maker_models ADD CONSTRAINT maker_models_pk PRIMARY KEY (maker_model_id);

ALTER TABLE maker_models ADD CONSTRAINT maker_model_uq UNIQUE (maker_id, model_name);

--fuel types
CREATE TABLE fuel_types(
    fuel_id     INTEGER GENERATED ALWAYS AS IDENTITY,
    fuel_name   TEXT NOT NULL
);

COMMENT ON COLUMN fuel_types.fuel_id IS
    'ID for fuel type of registered vehicle';

COMMENT ON COLUMN fuel_types.fuel_name IS
    'Type of fuel of the registered vehicle';

ALTER TABLE fuel_types ADD CONSTRAINT fuel_types_pk PRIMARY KEY (fuel_id);

ALTER TABLE fuel_types ADD CONSTRAINT fuel_types_uq UNIQUE (fuel_name);

-- registration_states
CREATE TABLE registration_states(
    state_id    INTEGER GENERATED ALWAYS AS IDENTITY,
    state_name  TEXT NOT NULL
);

COMMENT ON COLUMN registration_states.state_id IS
    'ID for the state/channel where the vehicle is registered';

COMMENT ON COLUMN registration_states.state_name IS
    'Name of state/channel where the vehicle is registered';

ALTER TABLE registration_states ADD CONSTRAINT registration_states_pk PRIMARY KEY (state_id);

ALTER TABLE registration_states ADD CONSTRAINT registration_states_uq UNIQUE (state_name);

--------------------------------------
-- ALTER FK constraints
--------------------------------------

--registrations FK
ALTER TABLE registrations
    ADD CONSTRAINT registrations_type_fk FOREIGN KEY (type_id)
        REFERENCES vehicle_types(type_id);

ALTER TABLE registrations
    ADD CONSTRAINT registrations_maker_model_fk FOREIGN KEY (maker_model_id)
        REFERENCES maker_models(maker_model_id);

ALTER TABLE registrations
    ADD CONSTRAINT registrations_fuel_fk FOREIGN KEY (fuel_id)
        REFERENCES fuel_types(fuel_id);

ALTER TABLE registrations
    ADD CONSTRAINT registrations_state_fk FOREIGN KEY (reg_state_id)
        REFERENCES registration_states(state_id);

--maker models FK
ALTER TABLE maker_models
    ADD CONSTRAINT maker_models_model_fk FOREIGN KEY (maker_id)
        REFERENCES makers(maker_id);
