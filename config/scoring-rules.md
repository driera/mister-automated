# MISTER FANTASY - GUÍA COMPLETA DE REGLAS Y MECÁNICAS

## ÍNDICE
1. [Objetivo del Juego](#objetivo-del-juego)
2. [Configuración Inicial](#configuración-inicial)
3. [Sistema de Puntuación](#sistema-de-puntuación)
4. [Mercado y Transferencias](#mercado-y-transferencias)
5. [Sistema de Cláusulas](#sistema-de-cláusulas)
6. [Reglas Críticas](#reglas-críticas)
7. [Consideraciones para Automatización](#consideraciones-para-automatización)
8. [Estructura de Datos](#estructura-de-datos)

---

## OBJETIVO DEL JUEGO

**Mister Fantasy** es un manager de fútbol fantasy basado en LaLiga española (Mundo Deportivo), donde el objetivo es acumular el **mayor número de puntos** al final de la temporada mediante:

- Gestión estratégica de plantilla (15 jugadores)
- Alineación óptima cada jornada (11 titulares)
- Compra/venta inteligente en el mercado
- Protección de jugadores clave mediante cláusulas
- Gestión financiera del presupuesto

**Ganador:** El usuario con más puntos totales al finalizar las 38 jornadas de LaLiga.

---

## CONFIGURACIÓN INICIAL

### Presupuesto y Plantilla

| Concepto | Valor | Notas |
|----------|-------|-------|
| **Presupuesto inicial** | 50.000.000€ | Fijo, no cambia entre temporadas |
| **Tamaño plantilla** | 11-18 jugadores | Obligatorio mantener siempre 11 para puntuar |
| **Distribución por posición** | 2 PT, 5 DF, 5 MC, 2 DL | Mínimo requerido por posición |

### Formaciones Permitidas

Las alineaciones deben seguir estas formaciones válidas (11 jugadores):

- **1-4-3-3** (1 PT, 4 DF, 3 MC, 3 DL)
- **1-3-4-3** (1 PT, 3 DF, 4 MC, 3 DL)
- **1-4-4-2** (1 PT, 4 DF, 4 MC, 2 DL)
- **1-4-5-1** (1 PT, 4 DF, 5 MC, 1 DL)
- **1-3-5-2** (1 PT, 3 DF, 5 MC, 2 DL)
- **1-5-4-1** (1 PT, 5 DF, 4 MC, 1 DL)
- **1-5-3-2** (1 PT, 5 DF, 3 MC, 2 DL)

---

## SISTEMA DE PUNTUACIÓN

### Fuentes de Puntuación

Los puntos se calculan basándose en el **rendimiento real** de los jugadores en LaLiga, utilizando estadísticas publicadas por:

- AS
- Marca
- Mundo Deportivo
- SofaScore

### Valores por Acción

#### Goles (varían según posición):
- **Portero (PT):** 6 puntos
- **Defensa (DF):** 5 puntos
- **Mediocampista (MC):** 4 puntos
- **Delantero (DL):** 3 puntos

#### Otros eventos:
- **Penalti convertido:** +3 puntos (adicional al gol)
- **Asistencia:** Varía según posición
- **Parada (PT):** Puntos variables
- **Tarjeta amarilla:** Penalización
- **Expulsión:**
  - Doble amarilla: -3 puntos
  - Roja directa: -6 puntos

### Bonificaciones

- **Bonificación por punto:** 10.000€ por cada punto conseguido
- Ejemplo: Jugador hace 5 puntos → Ganas 50.000€ extra

---

## MERCADO Y TRANSFERENCIAS

### Ciclos de Mercado

**IMPORTANTE:** Los fichajes NO se ejecutan instantáneamente.

| Concepto | Detalle |
|----------|---------|
| **Frecuencia de ciclos** | Varía por liga (ejemplo: diario a las 5:00 AM) |
| **Cierre de mercado** | 24 horas antes del inicio de jornada |
| **Inicio de jornada** | Cuando empieza el primer partido real (ej: viernes 21:00) |

### Tipos de Transacciones

#### 1. Pujas en el Mercado Libre
- **Mecánica:** Pujas secretas
- **Ganador:** Puja más alta
- **Desempate:** Primera puja realizada gana
- **Ejecución:** Próximo ciclo de mercado

#### 2. Ofertas entre Usuarios
- **Mecánica:** Oferta directa a otro manager
- **Respuesta:** Acepta/rechaza
- **Ejecución:** Próximo ciclo de mercado (si aceptada)

#### 3. Clausulazos
- **Mecánica:** Pago instantáneo de cláusula
- **Ejecución:** Inmediata (no espera ciclo)
- **Dinero recibido:** Disponible inmediatamente para reinvertir

---

## SISTEMA DE CLÁUSULAS

### Cláusula por Defecto

**Fórmula base:**
```
Cláusula = MAX(precio_compra, valor_mercado) × 1.5
```

**Excepción para jugadores baratos:**
```
Si valor ≤ 666.666€ → Cláusula mínima = 1.000.000€
```

### Niveles de Protección

Puedes **subir** la cláusula de tus jugadores para protegerlos:

| Nivel | Incremento | Cláusula Final |
|-------|-----------|----------------|
| **Base** | +0% | Valor × 1.5 |
| **Nivel 1** | +100% | Valor × 3.0 |
| **Nivel 2** | +150% | Valor × 3.75 |
| **Nivel 3** | +200% | Valor × 4.5 |

### Costes de Protección

**Fórmula:**
```
Coste = (20% del valor_máximo ÷ 3) × número_nivel
```

**Ejemplo práctico:**
```
Jugador de 10M:
- Nivel 1 (+100% → 20M): Coste = (20% × 20M ÷ 3) × 1 = 1.33M
- Nivel 2 (+150% → 25M): Coste = (20% × 25M ÷ 3) × 2 = 3.33M
- Nivel 3 (+200% → 30M): Coste = (20% × 30M ÷ 3) × 3 = 6.00M
```

### Bajar Cláusulas

**Recuperación:**
- Recibes **50% del dinero invertido** al bajar protección

**Cooldown:**
- **No puedes volver a subir** la cláusula durante **48 horas**

**Publicidad:**
- La bajada **se publica en el tablón de noticias**
- Alerta a tus rivales de que el jugador está más vulnerable

### Blindaje Automático

**Protección temporal tras fichaje:**
- Duración: 72 horas (según configuración de liga)
- Durante este tiempo: **No pueden clausularte** el jugador
- Permite tiempo para decidir si proteger permanentemente

---

## REGLAS CRÍTICAS

### ⚠️ Regla de Números Rojos

**LA REGLA MÁS IMPORTANTE:**

```
Si presupuesto_disponible < 0 al inicio de jornada
    → Recibes 0 PUNTOS esa jornada
```

**Detalles:**
- Se evalúa cuando empieza el **primer partido de la jornada**
- Aunque recuperes presupuesto **durante** la jornada (por bonificaciones), no cuenta
- El daño ya está hecho: 0 puntos garantizado

**Implicaciones para automatización:**
- Mantener **siempre buffer de seguridad** (ej: mínimo 5M disponible)
- Alertar urgentemente si presupuesto < 5M
- Priorizar ventas antes de compras si presupuesto ajustado

### Posiciones Vacías

**Penalización:**
```
-4 puntos por cada posición sin jugador alineado
```

**Ejemplo:**
- Alineación: 1-4-3-3 requiere 11 jugadores
- Si solo alineas 10 → -4 puntos
- Si solo alineas 8 → -12 puntos

### Timing de Jornada

**Inicio de jornada:**
- Cuando empieza el **primer partido real** de la jornada
- Típicamente: Viernes o sábado 21:00 (varía)

**Cierre de mercado:**
- 24 horas ANTES del inicio de jornada
- Ejemplo: Si jornada empieza sábado 21:00 → Mercado cierra viernes 21:00

---

## CONSIDERACIONES PARA AUTOMATIZACIÓN

### Prioridades del Bot

1. **Evitar números rojos** (máxima prioridad)
2. **Evitar posiciones vacías** (segunda prioridad)
3. **Optimizar alineación** según fixtures y rendimiento
4. **Gestionar cláusulas** de forma inteligente
5. **Identificar oportunidades** de fichajes

### Verificaciones Pre-Jornada

**Checklist automático:**
```python
def verificar_pre_jornada():
    checks = {
        'presupuesto_positivo': presupuesto_disponible > 0,
        'plantilla_completa': len(jugadores) == 15,
        'alineacion_valida': len(titulares) == 11,
        'formacion_correcta': formacion in FORMACIONES_VALIDAS,
        'buffer_seguridad': presupuesto_disponible > 5_000_000
    }
    
    if not all(checks.values()):
        ALERTA_CRITICA()
```

### Métricas Clave (KPIs)

**Para toma de decisiones:**

1. **Value Score:**
   ```
   Value Score = puntos_totales / (precio_actual / 1.000.000)
   ```
   - Mide eficiencia: puntos por millón invertido
   - Útil para identificar chollos vs. sobrevalorados

2. **Tendencia (últimos 5 partidos):**
   ```
   Tendencia = PROMEDIO(ultimos_5_puntos) - puntos_media_general
   ```
   - Positiva: Jugador en racha (mantener/comprar)
   - Negativa: Jugador en crisis (vender/descartar)

3. **ROI de Cláusulas:**
   ```
   ROI = (Riesgo_clausulazo × Valor_jugador) - Coste_protección
   ```
   - Si ROI positivo → Proteger vale la pena
   - Si ROI negativo → No proteger o nivel bajo

4. **Fixture Difficulty:**
   - Analizar próximos 3 partidos
   - Rivales débiles (posiciones 15-20) → Mayor probabilidad puntos
   - Rivales fuertes (posiciones 1-5) → Menor probabilidad

### Estrategias de Cláusulas

**Jugadores a proteger (nivel 2-3):**
- Value Score > 5
- Tendencia positiva
- Precio > 5M
- Titular habitual en equipo top 10

**Jugadores a NO proteger:**
- Value Score < 2
- Tendencia negativa
- Precio < 1M (no interesan a rivales)
- Suplentes o lesionados frecuentes

**Jugadores a "liberar" (facilitar robo):**
- Mal rendimiento persistente
- Ocupan espacio en plantilla
- Bajar cláusula para que rivales los clausulen
- Recuperas dinero + liberas cupo

### Timing de Acciones

**Antes del cierre de mercado (urgente):**
- Verificar presupuesto
- Confirmar pujas/ofertas
- Ajustar cláusulas si necesario

**Durante ciclo de mercado (oportunidad):**
- Monitorear clausulazos de rivales
- Aprovechar jugadores recién liberados
- Buscar chollos (alto value score, bajo precio)

**Post-jornada (análisis):**
- Actualizar stats de jugadores
- Calcular nuevos value scores
- Identificar ventas (rendimiento bajo)
- Identificar compras (rendimiento alto, precio razonable)

---

## ESTRUCTURA DE DATOS

### Base de Datos Supabase

#### Tabla: `mi_plantilla`
```sql
CREATE TABLE mi_plantilla (
    id SERIAL PRIMARY KEY,
    jugador VARCHAR(100) NOT NULL,
    equipo VARCHAR(100) NOT NULL,
    posicion VARCHAR(2) NOT NULL, -- PT, DF, MC, DL
    
    -- Financiero
    precio_actual DECIMAL DEFAULT 0,     -- Lo que pagaste
    valor_actual DECIMAL DEFAULT 0,      -- Vale AHORA
    clausula_actual DECIMAL,             -- Cláusula actual
    
    -- Rendimiento
    puntos_totales INT DEFAULT 0,
    puntos_media DECIMAL DEFAULT 0,
    partidos_jugados INT DEFAULT 0,
    ultimos_5_puntos INT[],              -- Array [2,5,3,11,2]
    goles INT DEFAULT 0,
    
    -- Contexto próxima jornada
    proximo_rival VARCHAR(100),
    blindado BOOLEAN DEFAULT FALSE,
    
    -- Estado
    es_titular BOOLEAN DEFAULT FALSE,
    es_capitan BOOLEAN DEFAULT FALSE,
    
    -- Metadata
    fecha_fichaje TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

#### Tabla: `config`
```sql
CREATE TABLE config (
    id SERIAL PRIMARY KEY,
    clave VARCHAR(50) UNIQUE NOT NULL,
    valor TEXT,
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Datos iniciales
INSERT INTO config (clave, valor) VALUES
    ('presupuesto_total', '50000000'),
    ('presupuesto_gastado', '0'),
    ('presupuesto_disponible', '50000000'),
    ('liga', 'LaLiga'),
    ('formacion_preferida', '1-4-3-3'),
    ('jornada_actual', '1'),
    ('puntos_totales_equipo', '0');
```

#### Tabla: `calendario_laliga`
```sql
CREATE TABLE calendario_laliga (
    id SERIAL PRIMARY KEY,
    temporada VARCHAR(20) DEFAULT '2025-2026',
    jornada INT NOT NULL,
    equipo_local VARCHAR(100) NOT NULL,
    equipo_visitante VARCHAR(100) NOT NULL,
    fecha_partido TIMESTAMPTZ,
    estado VARCHAR(20), -- 'pendiente', 'en_juego', 'finalizado'
    goles_local INT,
    goles_visitante INT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(temporada, jornada, equipo_local, equipo_visitante)
);
```

#### Tabla: `historial_decisiones`
```sql
CREATE TABLE historial_decisiones (
    id SERIAL PRIMARY KEY,
    fecha TIMESTAMPTZ DEFAULT NOW(),
    jornada INT,
    
    -- Decisiones
    alineacion JSONB,              -- {formacion, titulares[], capitan}
    formacion VARCHAR(10),
    fichajes_sugeridos JSONB,      -- {comprar[], vender[]}
    fichajes_ejecutados JSONB,     -- {comprados[], vendidos[]}
    
    -- Resultados
    puntos_obtenidos INT,
    presupuesto_post_jornada DECIMAL,
    
    -- Análisis IA
    analisis_ia TEXT,
    ejecutado BOOLEAN DEFAULT FALSE
);
```

#### Tabla: `contexto_manual`
```sql
CREATE TABLE contexto_manual (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMPTZ DEFAULT NOW(),
    tipo VARCHAR(50), -- 'clausulazo_recibido', 'oportunidad_mercado', 'lesion_urgente'
    jugador_afectado VARCHAR(100),
    descripcion TEXT,
    procesado BOOLEAN DEFAULT FALSE,
    relevancia INT, -- 1-5 para priorizar
    comando_origen VARCHAR(50)
);
```

### Funciones SQL Útiles

#### Actualizar próximos rivales
```sql
CREATE OR REPLACE FUNCTION actualizar_proximos_rivales(p_jornada INT)
RETURNS void AS $$
BEGIN
  UPDATE mi_plantilla AS mp
  SET 
    proximo_rival = (
      SELECT 
        CASE 
          WHEN c.equipo_local = mp.equipo THEN c.equipo_visitante
          WHEN c.equipo_visitante = mp.equipo THEN c.equipo_local
          ELSE NULL
        END
      FROM calendario_laliga c
      WHERE 
        c.temporada = '2025-2026'
        AND c.jornada = p_jornada
        AND (c.equipo_local = mp.equipo OR c.equipo_visitante = mp.equipo)
      LIMIT 1
    ),
    updated_at = NOW();
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

#### Limpiar calendario
```sql
CREATE OR REPLACE FUNCTION delete_all_calendario()
RETURNS void AS $$
BEGIN
  TRUNCATE calendario_laliga RESTART IDENTITY;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

---

## WORKFLOWS N8N RECOMENDADOS

### 1. Análisis Semanal (Lunes y Jueves 10:00)
```
Trigger: Schedule (Cron)
    ↓
Leer mi_plantilla
    ↓
Obtener stats API-Football
    ↓
Calcular value scores
    ↓
Claude API: Análisis completo
    ↓
Guardar recomendaciones
    ↓
Telegram: Enviar resumen
```

### 2. Comando /jornada (Telegram)
```
Trigger: Telegram mensaje
    ↓
IF: empieza con /jornada
    ↓
Extraer número jornada
    ↓
UPDATE config (jornada_actual)
    ↓
Ejecutar función actualizar_proximos_rivales()
    ↓
SELECT plantilla actualizada
    ↓
Formatear mensaje
    ↓
Telegram: Responder
```

### 3. Alertas de Presupuesto (Diario)
```
Trigger: Schedule (diario 8:00)
    ↓
Leer presupuesto_disponible
    ↓
IF: presupuesto < 5M
    ↓
Calcular ventas urgentes necesarias
    ↓
Telegram: ALERTA CRÍTICA
```

---

## COMANDOS TELEGRAM RECOMENDADOS

### Comandos Básicos
- `/jornada <número>` - Actualizar jornada y sincronizar rivales
- `/analizar` - Análisis completo del equipo
- `/alineacion` - Ver/generar alineación óptima
- `/presupuesto` - Estado financiero detallado
- `/stats` - Estadísticas generales

### Comandos de Gestión
- `/urgente <contexto>` - Análisis urgente con contexto
- `/clausulas` - Revisar gestión de cláusulas
- `/fichaje <jugador>` - Analizar oportunidad específica
- `/vender <jugador>` - Analizar venta específica
- `/comparar <j1> vs <j2>` - Comparativa entre jugadores

### Comandos de Sincronización
- `/sync <jugador>` - Sincronizar datos de un jugador
- `/sync_all` - Sincronizar toda la plantilla
- `/fix_data` - Corregir inconsistencias detectadas

---

## PROMPTS PARA CLAUDE API

### Estructura Base del Prompt

```markdown
# ROL
Eres un asistente experto en Mister Fantasy de LaLiga. Analiza datos objetivos y genera recomendaciones accionables.

# DATOS DE ENTRADA
## Mi Plantilla
[JSON plantilla]

## Presupuesto
- Disponible: {{presupuesto}}
- ALERTA: {{presupuesto < 5M ? "RIESGO NÚMEROS ROJOS" : "OK"}}

## Stats Rendimiento
[JSON stats]

## Próximos Partidos
[JSON fixtures]

## Contexto Adicional
{{urgent_context || "Análisis rutinario"}}

# REGLAS CRÍTICAS
1. Evitar números rojos (presupuesto < 0 = 0 puntos jornada)
2. Evitar posiciones vacías (-4 pts por posición)
3. Cláusulas como inversión (solo proteger value_score > 4)
4. Timing mercado (ciclo 5:00 AM, cierre 24h antes jornada)

# OUTPUT REQUERIDO (JSON)
{
  "alineacion": {
    "formacion": "1-4-3-3",
    "titulares": [...],
    "capitan": "...",
    "suplentes": [...]
  },
  "clausulas": {
    "subir": [{jugador, nivel, coste, razon}],
    "bajar": [{jugador, recupero, razon}]
  },
  "fichajes": {
    "vender": [{jugador, precio_minimo, razon}],
    "comprar": [{jugador, precio_maximo, value_score, razon}]
  },
  "presupuesto_proyectado": {...},
  "prioridades": ["1. ...", "2. ...", "3. ..."],
  "resumen": "Texto breve (max 500 chars)"
}

# TIPO ANÁLISIS
{{is_urgent ? "URGENTE: Reacción rápida" : "RUTINARIO: Análisis completo"}}
```

---

## GLOSARIO DE TÉRMINOS

| Término | Definición |
|---------|-----------|
| **Clausulazo** | Pago instantáneo de la cláusula de un jugador para robarlo |
| **Value Score** | Puntos por millón invertido (eficiencia) |
| **Blindaje** | Protección temporal tras fichaje (24-48h) |
| **Ciclo de mercado** | Momento específico donde se ejecutan transferencias |
| **Números rojos** | Presupuesto negativo (penalización: 0 puntos jornada) |
| **Cooldown** | Periodo de espera tras bajar cláusula (48h) |
| **Jornada** | Cada una de las 38 rondas de partidos de LaLiga |
| **Fixture** | Partido programado (calendario) |

---

## NOTAS FINALES

### Limitaciones Conocidas
- API-Football (plan gratuito): Solo datos hasta temporada 2024
- No scraping directo de Mister Fantasy (riesgos legales/técnicos)
- Puntos son estimaciones (proxy de API-Football)
- No acceso a datos de equipos rivales

### Recomendaciones de Uso
1. **Ejecutar análisis 2 veces por semana** (lunes post-jornada, jueves pre-jornada)
2. **Mantener buffer presupuesto mínimo 5M** (margen seguridad)
3. **Proteger solo jugadores value_score > 4** (ROI positivo)
4. **Revisar cláusulas 1 vez por semana** (ajustar según rendimiento)
5. **Usar comandos manuales** para reacciones urgentes (clausulazos, lesiones)

### Documentación Adicional
- **Mundo Deportivo Mister Fantasy:** https://mister.mundodeportivo.com
- **Reglas oficiales:** Consultar en plataforma
- **API-Football Docs:** https://www.api-football.com/documentation-v3

---

**Última actualización:** 12 de febrero de 2026  
**Versión:** 1.0  
**Autor:** Documentación generada para automatización de Mister Fantasy
