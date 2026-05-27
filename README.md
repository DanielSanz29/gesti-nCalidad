# QualityTrack · Gestor de incidencias y control de calidad

Aplicación web funcional creada como proyecto de portfolio para gestionar incidencias internas de una empresa: registro, prioridades, seguimiento y resolución.

## Motivación

Proyecto inspirado en la experiencia profesional previa de Daniel Sanz Castillo en control de calidad y coordinación. El objetivo es transformar una necesidad empresarial real en una interfaz web usable y presentable para puestos de Desarrollo Web Junior.

## Funcionalidades implementadas

- Dashboard con métricas de incidencias totales, pendientes, en revisión y resueltas.
- Alta de incidencias con área, prioridad, responsable y descripción.
- Búsqueda y filtros por estado y prioridad.
- Cambio de estado de cada incidencia.
- Rol demo de Administrador/Empleado; la eliminación solo se habilita en modo Administrador.
- Exportación de la información a JSON.
- Persistencia de datos mediante `localStorage`.
- Diseño responsive y profesional.

## Tecnologías

- React
- Vite
- CSS moderno responsive
- Lucide React
- localStorage para persistencia en esta versión MVP

## Ejecutar en local

```bash
npm install
npm run dev
```

## Build de producción

```bash
npm run build
```

El proyecto puede publicarse en Vercel importando el repositorio de GitHub.

## Alcance real y futuras mejoras

Esta versión es un **MVP frontend funcional**. No incorpora autenticación segura ni base de datos remota: los roles son de demostración y los datos se guardan en el navegador.

Siguientes mejoras propuestas:

- Backend con PHP y MySQL.
- Autenticación real y permisos por usuario.
- Historial de cambios y comentarios por incidencia.
- Adjuntar evidencias e informes exportables.

## Autor

**Daniel Sanz Castillo** · Desarrollador Web Junior  
Portfolio: añade aquí la URL de tu portfolio.
