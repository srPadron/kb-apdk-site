# Scoop

Gestor de paquetes para Windows. Instala en `C:\Users\TU_USUARIO\scoop` y no necesita permisos de administrador. Es ideal para herramientas de desarrollo (git, node, python...).

## Comandos básicos

```powershell
# Ver lo instalado
scoop list

# Buscar una aplicación
scoop search git

# Instalar
scoop install nodejs

# Desinstalar
scoop uninstall nodejs

# Información de una app (versión, ubicación, etc.)
scoop info nodejs

# Ubicación de instalación de una app
scoop prefix nodejs

# Dependencias de una app
scoop depends nodejs
```

## Actualizar

```powershell
# Actualizar Scoop (el propio gestor)
scoop update

# Actualizar todas las apps
scoop update *

# Actualizar una app concreta
scoop update nodejs
```

## Limpiar versiones antiguas

```powershell
scoop cleanup *
scoop cleanup nodejs
```

## Buckets (repositorios de apps)

Algunas apps no vienen por defecto:

```powershell
scoop bucket add extras
scoop bucket add versions
scoop bucket add nerd-fonts
```
