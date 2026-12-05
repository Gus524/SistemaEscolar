---
name: frontend-atomic-design
description: Separación Container/Presentational, HTML semántico y regla anti-Divitis del frontend. Úsala cuando crees o modifiques componentes, páginas o plantillas HTML.
---

# Componentes: contenedores, presentacionales y HTML semántico

## Cuándo usar esta skill

- Al crear una página (`features/**/pages/`) o un componente presentacional (`shared/ui/`, `features/**/component/`).
- Al escribir o revisar una plantilla HTML.

## Cómo usarla

### 1. Reglas

1. **Contenedor (smart):** vive en `pages/`, provee e inyecta facades, lee parámetros de ruta y pasa datos a hijos.
2. **Presentacional (dumb):** vive en `shared/ui/` o `component/`; solo `input()`, `output()` y `model()`. No inyecta facades, servicios de `core/services` ni `HttpClient`.
3. **HTML semántico:** usa `main`, `section`, `article`, `header`, `footer`, `nav`, `fieldset`/`legend`, `ul`/`li`, `table` según el significado. `div` solo para agrupar estilos sin significado.
4. **Anti-Divitis:** nunca más de 3 `<div>` anidados seguidos; `verify:frontend-invariants` lo bloquea.
5. **Accesibilidad mínima:** cada `input` tiene `label` asociado; botones con texto o `aria-label`.

### 2. Ejemplo

```html
<!-- ✅ Semántico -->
<article class="home-layout">
  <header class="brand-header"><h1>{{ instituto() }}</h1></header>
  <section class="user-data"><ng-content /></section>
</article>

<!-- ❌ Divitis -->
<div><div><div><div>{{ instituto() }}</div></div></div></div>
```
