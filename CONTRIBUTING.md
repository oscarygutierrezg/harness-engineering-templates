# Contribuir a Harness Engineering Templates

¡Gracias por tu interés en contribuir! 🎉

## 🤝 Cómo Contribuir

### Reportar Bugs

1. Verifica que el bug no haya sido reportado ya
2. Abre un issue con:
   - Descripción clara del problema
   - Template afectado
   - Pasos para reproducir
   - Comportamiento esperado vs actual

### Proponer Nuevos Templates

1. Abre un issue de tipo "Feature Request"
2. Describe el template propuesto:
   - Lenguaje/Framework
   - Arquitectura
   - Features principales
   - Por qué sería útil

### Mejorar Templates Existentes

1. Fork el repositorio
2. Crea un branch: `git checkout -b mejora/nombre-template`
3. Realiza tus cambios siguiendo las convenciones
4. Asegúrate de que los scripts funcionen:
   ```bash
   cd template-modificado
   ./init.sh
   ./template-init.sh  # Prueba la parametrización
   ```
5. Commit con mensaje descriptivo
6. Push y abre un Pull Request

## 📋 Requisitos para Nuevos Templates

Un template válido debe incluir:

### Archivos obligatorios

- ✅ `README.md` - Documentación completa
- ✅ `TEMPLATE.md` - Guía de uso como template
- ✅ `feature_list.json` - Lista de features (mínimo 6)
- ✅ `init.sh` - Script de verificación
- ✅ `template-init.sh` - Script de parametrización
- ✅ `template-reset.sh` - Reset a estado original

### Sistema agéntico

- ✅ `.claude/agents/` (leader.md, implementer.md, reviewer.md)
- ✅ `.claude/settings.json`
- ✅ `AGENTS.md`, `CLAUDE.md`, `CHECKPOINTS.md`

### Documentación

- ✅ `docs/architecture.md` - Arquitectura del proyecto
- ✅ `docs/conventions.md` - Convenciones de código
- ✅ `docs/verification.md` - Cómo verificar

### Progress tracking

- ✅ `progress/current.md` - Estado actual
- ✅ `progress/history.md` - Historial

### Docker

- ✅ `Dockerfile` - Multi-stage build optimizado
- ✅ `.dockerignore`
- ✅ `DOCKER.md` - Documentación Docker

### Estructura de código

- ✅ `src/` con subcarpetas organizadas
- ✅ `tests/` (unit, integration, functional)
- ✅ Solo archivos `.gitkeep` en carpetas vacías
- ✅ Solo archivo de entrada principal (Application, main.py, main.go, main.rs)

## 🎯 Convenciones

### Nombres de placeholders

Usar consistentemente:
- `{{PROJECT_NAME}}` - Nombre del proyecto
- `{{PACKAGE_NAME}}` - Nombre del paquete
- `{{MODULE_NAME}}` - Módulo (Go)
- `{{GROUP_ID}}` - Group ID (Maven)
- `{{ARTIFACT_ID}}` - Artifact ID (Maven)

### Scripts

- Bash con `set -euo pipefail` (o `set -u` para init.sh)
- Colores consistentes: GREEN, YELLOW, RED, NC
- Mensajes claros y descriptivos
- Validación de inputs en `template-init.sh`

### feature_list.json

```json
{
  "features": [
    {
      "id": "feature_id",
      "title": "Título descriptivo",
      "status": "pending",
      "dependencies": [],
      "files": [],
      "tests": []
    }
  ]
}
```

### Documentación

- Markdown válido
- Enlaces relativos cuando sea posible
- Ejemplos de uso concretos
- Capturas de pantalla si aplica

## 🧪 Testing

Antes de abrir un PR, verifica:

```bash
# 1. Script de verificación funciona
./init.sh

# 2. Parametrización funciona correctamente
./template-init.sh
# Proporcionar valores de prueba

# 3. Reset funciona
./template-reset.sh

# 4. Docker build exitoso
docker build -t test .

# 5. Estructura correcta
tree -L 2 -a -I '.git|target'
```

## 📝 Estilo de Commits

Usar commits descriptivos:

```
feat(java): Agregar soporte para PostgreSQL
fix(python): Corregir validación en template-init.sh
docs(readme): Actualizar ejemplos de uso
refactor(rust): Mejorar estructura de carpetas
```

Prefijos:
- `feat`: Nueva funcionalidad
- `fix`: Corrección de bug
- `docs`: Documentación
- `refactor`: Refactorización
- `test`: Tests
- `chore`: Mantenimiento

## ❓ Preguntas

Si tienes dudas, abre un issue con la etiqueta `question`.

## 📜 Código de Conducta

- Sé respetuoso y profesional
- Acepta críticas constructivas
- Enfócate en lo mejor para el proyecto
- Ayuda a otros contribuidores

---

¡Gracias por contribuir a Harness Engineering Templates! 🚀
