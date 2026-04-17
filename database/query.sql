CREATE TABLE users (
    id              BIGSERIAL PRIMARY KEY,
    uuid            UUID NOT NULL DEFAULT gen_random_uuid(),
    name            TEXT NOT NULL,
    email           TEXT NOT NULL UNIQUE,
    password_hash   TEXT NOT NULL,
    status          SMALLINT NOT NULL DEFAULT 1,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted_at      TIMESTAMPTZ,

    CONSTRAINT users_status_check CHECK (status IN (0,1,2))
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_status ON users(status);
``

CREATE TABLE records (
    id              BIGSERIAL PRIMARY KEY,
    uuid            UUID NOT NULL DEFAULT gen_random_uuid(),

    title           TEXT NOT NULL,
    description     TEXT,

    status          SMALLINT NOT NULL DEFAULT 0,
    created_by      BIGINT NOT NULL REFERENCES users(id),
    updated_by      BIGINT REFERENCES users(id),

    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    deleted_at      TIMESTAMPTZ,

    CONSTRAINT records_status_check CHECK (status IN (0,1,2,3))
);

CREATE INDEX idx_records_status ON records(status);
CREATE INDEX idx_records_created_by ON records(created_by);
CREATE INDEX idx_records_created_at ON records(created_at);

CREATE TABLE record_status_history (
    id          BIGSERIAL PRIMARY KEY,
    record_id  BIGINT NOT NULL REFERENCES records(id) ON DELETE CASCADE,
    old_status SMALLINT,
    new_status SMALLINT NOT NULL,
    changed_by BIGINT REFERENCES users(id),
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_record_status_history_record_id 
    ON record_status_history(record_id);

CREATE TABLE record_files (
    id          BIGSERIAL PRIMARY KEY,
    record_id  BIGINT NOT NULL REFERENCES records(id) ON DELETE CASCADE,
    file_name  TEXT NOT NULL,
    file_path  TEXT NOT NULL,
    mime_type  TEXT,
    file_size  BIGINT,
    uploaded_by BIGINT NOT NULL REFERENCES users(id),
    uploaded_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_record_files_record_id 
    ON record_files(record_id);

CREATE TABLE audit_logs (
    id            BIGSERIAL PRIMARY KEY,
    entity_name   TEXT NOT NULL,
    entity_id     BIGINT NOT NULL,
    action        TEXT NOT NULL,
    old_data      JSONB,
    new_data      JSONB,
    performed_by BIGINT REFERENCES users(id),
    performed_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_audit_entity 
    ON audit_logs(entity_name, entity_id);
CREATE INDEX idx_audit_performed_at 
    ON audit_logs(performed_at);

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE INDEX idx_records_active
ON records(status) 
WHERE deleted_at IS NULL;