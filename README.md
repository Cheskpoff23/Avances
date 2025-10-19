# Resumen sobre Metodologías Avanzadas en Gestión de Mantenimiento Industrial

## Descripción
Este documento LaTeX presenta un resumen académico sobre las principales metodologías de gestión de mantenimiento industrial moderno, siguiendo las normas APA 7ma edición.

## Archivos incluidos
- `resumen_mantenimiento.tex` - Documento principal en LaTeX
- `referencias.bib` - Base de datos bibliográfica en formato BibTeX
- `README.md` - Este archivo

## Estructura del documento

### Secciones principales:
1. **Introducción** - Contextualización de la evolución del mantenimiento industrial
2. **Diseño para la Mantenibilidad (DfM)** - Filosofía proactiva de diseño
3. **Mantenimiento Centrado en Confiabilidad (RCM)** - Metodología sistemática basada en funciones
4. **Mantenimiento Productivo Total (TPM)** - Filosofía organizacional integral
5. **Benchmarking y Mantenimiento de Clase Mundial** - Comparación con mejores prácticas
6. **Reingeniería de Procesos de Mantenimiento (BPR)** - Rediseño radical de procesos
7. **Integración de Metodologías** - Enfoques híbridos y Lean Six Sigma
8. **Conclusiones** - Síntesis de la transformación paradigmática

## Mejoras realizadas al resumen original

### Estructura y contenido:
- ✅ **Condensación significativa**: Reducción aproximada del 30% manteniendo ideas clave
- ✅ **Referencias cruzadas**: Todas las afirmaciones están respaldadas con citas bibliográficas
- ✅ **Formato APA 7ma edición**: Configuración completa de márgenes, espaciado y estilo
- ✅ **Abstract incluido**: Resumen académico al inicio del documento
- ✅ **Mejora de coherencia**: Transiciones fluidas entre secciones
- ✅ **Énfasis en datos cuantitativos**: Estadísticas y métricas clave destacadas

### Referencias bibliográficas:
- 📚 **25 referencias de las URLs proporcionadas** correctamente formateadas
- 📚 **10 referencias académicas adicionales** de literatura clásica y fundamental:
  - Moubray (1997) - Fundador de RCM
  - Nakajima (1988) - Creador del TPM
  - Hammer & Champy (1993) - Reingeniería de procesos
  - Blanchard et al. (1995) - Mantenibilidad
  - Ahuja & Khamba (2008) - Revisión de literatura TPM
  - Y otras fuentes académicas relevantes

## Compilación del documento

### Requisitos:
- Distribución de LaTeX (MiKTeX, TeX Live, o MacTeX)
- Los siguientes paquetes LaTeX:
  - `babel` (español)
  - `apacite` (estilo APA)
  - `times` (fuente Times New Roman)
  - `geometry` (márgenes)
  - `setspace` (espaciado doble)
  - `hyperref` (hipervínculos)

### Pasos para compilar:

#### Opción 1: Usando pdfLaTeX (recomendado)
```bash
pdflatex resumen_mantenimiento.tex
bibtex resumen_mantenimiento
pdflatex resumen_mantenimiento.tex
pdflatex resumen_mantenimiento.tex
```

#### Opción 2: Usando XeLaTeX
```bash
xelatex resumen_mantenimiento.tex
bibtex resumen_mantenimiento
xelatex resumen_mantenimiento.tex
xelatex resumen_mantenimiento.tex
```

#### Opción 3: Usando Overleaf
1. Sube ambos archivos (.tex y .bib) a un nuevo proyecto en Overleaf
2. El sistema compilará automáticamente

### Notas importantes:
- ⚠️ Es necesario compilar **tres veces** para que las referencias se actualicen correctamente
- ⚠️ La primera compilación genera archivos auxiliares (.aux)
- ⚠️ BibTeX procesa las referencias
- ⚠️ Las dos últimas compilaciones incorporan las referencias al documento final

## Formato APA 7ma edición implementado

### Características:
- ✅ Márgenes de 2.54 cm (1 pulgada) en todos los lados
- ✅ Fuente Times New Roman 12pt
- ✅ Espaciado doble en todo el documento
- ✅ Sangría de primera línea de 1.27 cm (0.5 pulgadas)
- ✅ Página de título con título, autor y fecha
- ✅ Abstract en página separada
- ✅ Citas en texto en formato (Autor, año)
- ✅ Lista de referencias en orden alfabético
- ✅ DOI incluidos cuando están disponibles
- ✅ URLs con hipervínculos activos

## Recomendaciones para investigación adicional

### Bases de datos académicas sugeridas:
1. **Scopus** - Buscar términos: "Total Productive Maintenance", "Reliability Centered Maintenance", "Design for Maintainability"
2. **Web of Science** - Filtrar por área: Engineering, Industrial; Operations Research & Management Science
3. **IEEE Xplore** - Enfoque en: Maintenance 4.0, Predictive Maintenance, Industry 4.0
4. **ScienceDirect** - Journals relevantes: Computers & Industrial Engineering, Journal of Quality in Maintenance Engineering
5. **Google Scholar** - Para literatura gris y documentos técnicos

### Palabras clave recomendadas:
- "Total Productive Maintenance" AND "Overall Equipment Effectiveness"
- "Reliability Centered Maintenance" AND "failure mode"
- "Design for Maintainability" AND "life cycle cost"
- "Maintenance benchmarking" AND "world class"
- "Business process reengineering" AND "maintenance"
- "Lean Six Sigma" AND "maintenance optimization"
- "Industry 4.0" AND "predictive maintenance"

## Personalización

### Para personalizar el documento:
1. Edita el campo `\author{[Nombre del Autor]}` en la línea 26 del archivo .tex
2. Modifica el título si es necesario en la línea 25
3. Añade o elimina referencias según tus necesidades en el archivo .bib
4. Ajusta el contenido de las secciones según tu enfoque específico

## Autor y contacto
**Fecha de creación:** 19 de octubre de 2025
**Versión:** 1.0

---
*Documento generado para el curso de Lubricación y Mantenimiento - Corte 2 - Taller 2*
