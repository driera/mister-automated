-- 001_initial_schema.sql
-- Initial schema for Mister Automated

BEGIN;

-- Team configuration (key-value store)
CREATE TABLE IF NOT EXISTS team_config (
    id          SERIAL PRIMARY KEY,
    clave       TEXT UNIQUE NOT NULL,
    valor       TEXT NOT NULL,
    updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- Season calendar / fixtures
CREATE TABLE IF NOT EXISTS season_calendar (
    id                  SERIAL PRIMARY KEY,
    temporada           TEXT NOT NULL,
    jornada             INTEGER NOT NULL,
    equipo_local        TEXT NOT NULL,
    equipo_visitante    TEXT NOT NULL,
    fecha_partido       TIMESTAMPTZ,
    estado              TEXT DEFAULT 'pendiente',
    goles_local         INTEGER,
    goles_visitante     INTEGER,
    created_at          TIMESTAMPTZ DEFAULT NOW()
);

-- Team players
CREATE TABLE IF NOT EXISTS team (
    id                  SERIAL PRIMARY KEY,
    jugador             TEXT NOT NULL,
    equipo              TEXT NOT NULL,
    posicion            TEXT NOT NULL,
    precio_actual       TEXT DEFAULT '0',
    clausula            TEXT,
    puntos_totales      INTEGER DEFAULT 0,
    puntos_media        TEXT DEFAULT '0',
    partidos_jugados    INTEGER DEFAULT 0,
    ultimos_5_puntos    TEXT,
    fecha_fichaje       DATE,
    es_titular          BOOLEAN DEFAULT false,
    es_capitan          BOOLEAN DEFAULT false,
    created_at          TIMESTAMPTZ DEFAULT NOW(),
    updated_at          TIMESTAMPTZ DEFAULT NOW(),
    valor_actual        TEXT DEFAULT '0',
    blindado            BOOLEAN DEFAULT false,
    proximo_rival       TEXT,
    goles               INTEGER DEFAULT 0
);

-- Decision log
CREATE TABLE IF NOT EXISTS decisions (
    id                  SERIAL PRIMARY KEY,
    matchday            INTEGER NOT NULL,
    decision_type       TEXT NOT NULL,
    ai_recommendation   JSONB,
    actual_decision     JSONB,
    outcome             JSONB,
    notes               TEXT,
    created_at          TIMESTAMPTZ DEFAULT NOW(),
    updated_at          TIMESTAMPTZ DEFAULT NOW()
);

COMMIT;
