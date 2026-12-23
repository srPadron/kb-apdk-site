# Docker Compose: comandos habituales

Todos los comandos se ejecutan en el directorio que contiene `docker-compose.yml` (o `compose.yaml`).

## Levantar y bajar el stack

```bash
# Crea y levanta los servicios definidos
docker compose up
docker compose up -d                 # en segundo plano (detached)
docker compose up --build            # reconstruye las imágenes antes de levantar

# Detiene y elimina contenedores y red del compose
docker compose down
docker compose down -v               # además elimina volúmenes (datos persistentes)
docker compose down --rmi all        # además elimina las imágenes asociadas
docker compose down --remove-orphans # elimina contenedores huérfanos
```

## Arrancar, parar y reiniciar

```bash
docker compose start     # inicia contenedores existentes (no crea nada)
docker compose stop      # detiene sin eliminar
docker compose restart   # detiene y vuelve a arrancar
```

## Construir imágenes

```bash
docker compose build
docker compose build --no-cache   # ignora la caché y reconstruye todo
docker compose build --pull       # descarga la imagen base más reciente antes de construir
```

## Estado y logs

```bash
docker compose ps                 # contenedores del compose, estado y puertos
docker compose logs               # logs de todos los servicios
docker compose logs -f            # modo follow (tiempo real)
docker compose logs mongo         # logs de un servicio
docker compose top                # procesos dentro de cada servicio
```

## Ejecutar dentro de un contenedor

```bash
# Entrar en un contenedor que ya está corriendo
docker compose exec mongo bash
docker compose exec mongo mongosh

# Ejecutar un servicio aislado, creando un contenedor nuevo
docker compose run --rm mongo bash
```

Diferencia: `exec` entra en un contenedor en ejecución; `run` crea uno nuevo solo para ese comando.

## Configuración e imágenes

```bash
docker compose config    # valida y muestra la configuración final (incluye overrides)
docker compose pull      # descarga las imágenes antes de un up
docker compose rm        # elimina contenedores detenidos
```

## Resumen

| Comando | Para qué sirve |
|---|---|
| `up` | Crear y levantar todo |
| `down` | Bajar y eliminar contenedores y red |
| `start` / `stop` / `restart` | Gestionar contenedores existentes |
| `build` | Construir imágenes |
| `ps` | Ver contenedores |
| `logs` | Ver logs |
| `exec` | Ejecutar en un contenedor activo |
| `run` | Crear un contenedor temporal |
| `pull` | Descargar imágenes |
| `config` | Validar y expandir la configuración |
| `rm` | Eliminar contenedores detenidos |
