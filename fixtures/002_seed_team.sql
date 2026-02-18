-- 002_seed_team.sql
-- Sample team for local development (subset of real squad)

INSERT INTO team (jugador, equipo, posicion, precio_actual, es_titular, proximo_rival) VALUES
    ('Dani Cárdenas', 'Rayo Vallecano', 'PT', '160000', true, 'Atletico Madrid'),
    ('Juan Carlos Martín', 'Girona', 'PT', '160000', true, 'Barcelona'),
    ('Dani Carvajal', 'Real Madrid', 'DF', '2826000', true, 'Real Sociedad'),
    ('Kike Salas', 'Sevilla', 'DF', '2337000', true, 'Alaves'),
    ('Andrés Castrín', 'Sevilla', 'DF', '160000', true, 'Alaves'),
    ('Aritz Elustondo', 'Real Sociedad', 'DF', '160000', true, 'Real Madrid'),
    ('Antonio Blanco', 'Alaves', 'MC', '6085000', true, 'Sevilla'),
    ('Carlos Soler', 'Real Sociedad', 'MC', '7725000', true, 'Real Madrid'),
    ('Jan Virgili', 'Mallorca', 'MC', '5419000', true, 'Real Betis'),
    ('Jon Ander Alasagasti', 'Levante', 'MC', '271000', true, 'Valencia'),
    ('Pablo Martínez', 'Levante', 'MC', '1268000', true, 'Valencia'),
    ('Tai Abed', 'Levante', 'MC', '160000', true, 'Valencia'),
    ('Carlos Espí', 'Levante', 'DL', '160000', true, 'Valencia'),
    ('Joselu Pérez', 'Getafe', 'DL', '188000', true, 'Villarreal'),
    ('Juanmi Jimenez', 'Getafe', 'DL', '171000', true, 'Villarreal');
