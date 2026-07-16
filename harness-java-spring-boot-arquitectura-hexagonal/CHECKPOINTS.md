# CHECKPOINTS — Evaluación del estado final

> En sistemas multi-agente no se evalúa el camino, se evalúa el destino.
> Estos son los checkpoints objetivos que un juez (humano o IA) puede usar
> para decidir si el proyecto está sano.

## C1 — El arnés está completo

- [ ] Existen los 4 archivos base: `AGENTS.md`, `init.sh`, `feature_list.json`,
      `progress/current.md`.
- [ ] Existen los 3 docs: `docs/architecture.md`, `docs/conventions.md`,
      `docs/verification.md`.
- [ ] `./init.sh` termina con exit code 0.

## C2 — El estado es coherente

- [ ] Como mucho una feature en `in_progress` en `feature_list.json`.
- [ ] Toda feature `done` tiene tests asociados que pasan.
- [ ] `progress/current.md` está vacío o describe la sesión activa
      (no contiene basura de sesiones anteriores).

## C3 — El código respeta arquitectura hexagonal

- [ ] Domain layer (`domain/`) NO importa Spring ni JPA.
- [ ] Application layer solo depende de domain.
- [ ] Infrastructure implementa ports definidos en domain.
- [ ] Existen mappers explícitos entre domain models y JPA entities.
- [ ] Use cases son interfaces en `domain/port/in/`.
- [ ] Repository ports son interfaces en `domain/port/out/`.
- [ ] Solo dependencias declaradas en `pom.xml` (Spring Boot y necesarias).
- [ ] No hay `System.out.println()` sueltos para debug, ni TODOs sin contexto.

## C4 — La verificación es real

- [ ] `test/unit/` tiene tests de domain y application SIN @SpringBootTest.
- [ ] `test/integration/` tiene tests de adapters con contexto mínimo.
- [ ] `test/functional/` tiene tests end-to-end con @SpringBootTest.
- [ ] Los tests son independientes y no dependen del orden de ejecución.
- [ ] `mvn test` muestra > 0 tests y todos verdes.

## C5 — La sesión se cerró bien

- [ ] No hay archivos sin trackear sospechosos (`*.class`, `target/`
      fuera del `.gitignore`).
- [ ] `progress/history.md` tiene una entrada por la última sesión.
- [ ] La última feature trabajada está reflejada en su estado correcto.

---

**Cómo usar este archivo:** un agente revisor (`.claude/agents/reviewer.md`)
recorre cada checkbox, marca `[x]` o `[ ]`, y rechaza el cierre de sesión
si quedan boxes vacíos en C1-C5.
