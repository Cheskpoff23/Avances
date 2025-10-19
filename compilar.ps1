# Script de compilación para el documento LaTeX
# Usar en PowerShell

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  Compilación de Documento LaTeX con Referencias" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Verificar si existe el archivo .tex
if (-Not (Test-Path "resumen_mantenimiento.tex")) {
    Write-Host "ERROR: No se encuentra el archivo resumen_mantenimiento.tex" -ForegroundColor Red
    exit 1
}

# Verificar si existe el archivo .bib
if (-Not (Test-Path "referencias.bib")) {
    Write-Host "ERROR: No se encuentra el archivo referencias.bib" -ForegroundColor Red
    exit 1
}

Write-Host "Archivos encontrados correctamente" -ForegroundColor Green
Write-Host ""

# Primera compilación con pdflatex
Write-Host "[1/4] Primera compilación con pdflatex..." -ForegroundColor Yellow
pdflatex -interaction=nonstopmode resumen_mantenimiento.tex

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR en la primera compilación" -ForegroundColor Red
    exit 1
}

Write-Host "Primera compilación completada" -ForegroundColor Green
Write-Host ""

# Compilación de referencias con bibtex
Write-Host "[2/4] Procesando referencias con bibtex..." -ForegroundColor Yellow
bibtex resumen_mantenimiento

if ($LASTEXITCODE -ne 0) {
    Write-Host "ADVERTENCIA: Posibles errores en referencias" -ForegroundColor Yellow
}

Write-Host "Referencias procesadas" -ForegroundColor Green
Write-Host ""

# Segunda compilación con pdflatex
Write-Host "[3/4] Segunda compilación con pdflatex..." -ForegroundColor Yellow
pdflatex -interaction=nonstopmode resumen_mantenimiento.tex

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR en la segunda compilación" -ForegroundColor Red
    exit 1
}

Write-Host "Segunda compilación completada" -ForegroundColor Green
Write-Host ""

# Tercera compilación con pdflatex
Write-Host "[4/4] Tercera compilación con pdflatex..." -ForegroundColor Yellow
pdflatex -interaction=nonstopmode resumen_mantenimiento.tex

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR en la tercera compilación" -ForegroundColor Red
    exit 1
}

Write-Host "Tercera compilación completada" -ForegroundColor Green
Write-Host ""

# Verificar si se generó el PDF
if (Test-Path "resumen_mantenimiento.pdf") {
    Write-Host "==================================================" -ForegroundColor Cyan
    Write-Host "  ¡COMPILACIÓN EXITOSA!" -ForegroundColor Green
    Write-Host "==================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Archivo generado: resumen_mantenimiento.pdf" -ForegroundColor Green
    
    # Limpiar archivos auxiliares (opcional)
    Write-Host ""
    $cleanup = Read-Host "¿Desea limpiar archivos auxiliares? (s/n)"
    
    if ($cleanup -eq "s" -or $cleanup -eq "S") {
        Write-Host "Limpiando archivos auxiliares..." -ForegroundColor Yellow
        Remove-Item -Path "*.aux", "*.log", "*.out", "*.bbl", "*.blg", "*.toc" -ErrorAction SilentlyContinue
        Write-Host "Archivos auxiliares eliminados" -ForegroundColor Green
    }
    
    Write-Host ""
    $open = Read-Host "¿Desea abrir el PDF? (s/n)"
    
    if ($open -eq "s" -or $open -eq "S") {
        Start-Process "resumen_mantenimiento.pdf"
    }
    
} else {
    Write-Host "ERROR: No se generó el archivo PDF" -ForegroundColor Red
    Write-Host "Revise los archivos .log para más información" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Proceso completado" -ForegroundColor Cyan
