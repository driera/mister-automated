-- 001_seed_team_config.sql
-- Sample team configuration for local development

INSERT INTO team_config (clave, valor) VALUES
    ('presupuesto_total', '50000000'),
    ('presupuesto_gastado', '27250000'),
    ('presupuesto_disponible', '22750000'),
    ('liga', 'LaLiga'),
    ('formacion_preferida', '1-4-3-3'),
    ('jornada_actual', '24'),
    ('puntos_totales_equipo', '0')
ON CONFLICT (clave) DO UPDATE SET valor = EXCLUDED.valor;
