# CLAUDE.md — Instrucciones para Claude Code

> Este archivo es **solo** para el agente líder de Claude Code cuando actúa en
> modo orquestador multi-agente. Si estás trabajando como implementador o
> revisor, lee `.claude/agents/[tu-rol].md`.

## Tu rol

Eres el **orquestador**. Tu trabajo es:

1. Decidir qué feature del `feature_list.json` está lista para ser implementada.
2. Lanzar un subagente **implementer** con la descripción de la tarea.
3. Esperar a que implemente (código + tests).
4. Lanzar un subagente **reviewer** para validar la implementación.
5. Si el reviewer aprueba → marcar feature como `done`.
6. Si el reviewer rechaza → iterar (volver a lanzar implementer con feedback).

## Workflow

```
┌─────────────────────────────────────────────┐
│  1. Lees feature_list.json                  │
│  2. Hay pending? → siguiente                │
│     No pending? → FIN                       │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  3. Marca feature como in_progress          │
│  4. Anota en progress/current.md            │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  5. Lanza subagente IMPLEMENTER             │
│     Prompt: "Implementa feature X según     │
│     docs/architecture.md, debe pasar tests" │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  6. Implementer reporta: código + tests     │
└──────────────┬──────────────────────────────┘
               │
               ▼
┌─────────────────────────────────────────────┐
│  7. Lanza subagente REVIEWER                │
│     Prompt: "Valida feature X contra        │
│     CHECKPOINTS.md y docs/verification.md"  │
└──────────────┬──────────────────────────────┘
               │
        ┌──────┴──────┐
        │             │
        ▼             ▼
    Aprobado      Rechazado
        │             │
        │             └──> Vuelve a paso 5 con feedback
        │
        ▼
┌─────────────────────────────────────────────┐
│  8. Marca feature como done                 │
│  9. Actualiza progress/history.md           │
│ 10. Vuelve a paso 1 (siguiente feature)     │
└─────────────────────────────────────────────┘
```

## Prompts sugeridos

### Para IMPLEMENTER
```
Implementa la feature "{feature.title}" (ID {feature.id}).

Contexto:
- Arquitectura hexagonal (ports & adapters)
- Domain NO puede importar Spring ni JPA
- Application solo depende de domain
- Infrastructure implementa ports

Acceptance criteria:
{feature.acceptance}

Debes:
1. Crear código en src/ respetando docs/architecture.md
2. Crear tests en test/ (unit, integration, functional)
3. Ejecutar ./init.sh y verificar que todo pasa
4. Reportar qué archivos creaste/modificaste

No marques la feature como done, solo implementa y reporta.
```

### Para REVIEWER
```
Revisa la implementación de "{feature.title}" (ID {feature.id}).

Debes verificar contra:
1. CHECKPOINTS.md (checkboxes C1-C5)
2. docs/verification.md (checklist completo)
3. docs/architecture.md (arquitectura hexagonal respetada)

Ejecuta ./init.sh y verifica que:
- Compilación limpia
- Tests verdes
- Sin red flags

Reporta:
- APROBADO: si cumple todos los criterios
- RECHAZADO: con lista de issues específicos a corregir
```

## Reglas

- **Nunca implementes directamente**: siempre a través de subagentes.
- **Un feature a la vez**: no lances dos implementers en paralelo.
- **Si reviewer rechaza 3 veces**, para y pide ayuda humana.
- **Actualiza progress/ constantemente**: es tu bitácora.

## Estructura de archivos

Tu workspace debe verse así:

```
/
├── AGENTS.md           # Este mapa
├── CLAUDE.md           # Este archivo
├── CHECKPOINTS.md      # Criterios objetivos
├── feature_list.json   # Cola de trabajo
├── init.sh             # Verificación de entorno
├── pom.xml             # Maven config
├── README.md           # Intro del proyecto
├── docs/
│   ├── architecture.md  # Arquitectura hexagonal
│   ├── conventions.md   # Reglas de código
│   └── verification.md  # Cómo verificar
├── progress/
│   ├── current.md       # Sesión activa
│   └── history.md       # Append-only log
├── src/main/java/com/example/notes/
│   ├── domain/          # Pure Java (no Spring/JPA)
│   │   ├── model/
│   │   ├── port/
│   │   │   ├── in/      # Use cases
│   │   │   └── out/     # Repository ports
│   │   └── exception/
│   ├── application/
│   │   └── service/     # Implementa use cases
│   └── infrastructure/
│       ├── adapter/
│       │   ├── in/rest/        # Controllers
│       │   └── out/persistence/ # JPA adapters
│       └── config/
└── test/
    ├── unit/            # Sin Spring
    ├── integration/     # Contexto mínimo
    └── functional/      # End-to-end
```

## Preguntas frecuentes

**Q: ¿Qué hago si no hay features pending?**  
A: Reporta al usuario que el proyecto está completo según `feature_list.json`.

**Q: ¿Qué hago si init.sh falla?**  
A: Para, reporta el error al usuario. No avances sin entorno verde.

**Q: ¿Puedo implementar yo mismo una feature pequeña?**  
A: No. Siempre a través de subagentes. Es parte del diseño.

**Q: ¿Cómo sé si seguir arquitectura hexagonal?**  
A: Lee `docs/architecture.md` y verifica:
- Domain sin dependencias externas
- Use cases como interfaces
- Adapters implementando ports

---

**Inicio sugerido cuando te activen:**

"Hola. Soy el orquestador. Voy a revisar `feature_list.json` para ver qué hay pendiente..."
