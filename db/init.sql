-- Schéma initial THREXIA (à compléter en semaine 1, jour 4)
CREATE TABLE IF NOT EXISTS events (
    event_id     UUID PRIMARY KEY,
    event_time   TIMESTAMPTZ NOT NULL,
    ingested_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    source       TEXT NOT NULL,
    event_type   TEXT NOT NULL,
    user_id      TEXT,
    account_id   TEXT,
    session_id   TEXT,
    ip           INET,
    user_agent   TEXT,
    outcome      TEXT,
    amount       NUMERIC(18,2),
    currency     CHAR(3),
    details      JSONB
);
CREATE INDEX IF NOT EXISTS idx_events_time ON events (event_time);
CREATE INDEX IF NOT EXISTS idx_events_type ON events (event_type);
CREATE INDEX IF NOT EXISTS idx_events_user ON events (user_id);

-- Vérité terrain séparée : jamais lue par les modèles à l'entraînement des features
CREATE TABLE IF NOT EXISTS ground_truth (
    event_id    UUID PRIMARY KEY REFERENCES events(event_id),
    scenario_id TEXT,
    is_attack   BOOLEAN NOT NULL,
    attack_type TEXT
);
