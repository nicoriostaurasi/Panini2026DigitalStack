# Panini 2026 Digital Stack

Monorepo para correr el ecosistema completo de Panini Digital:

- `Panini2026DigitalBackend`: API, usuarios, perfiles sincronizados y servidor estatico del Manager.
- `Panini2026DigitalManager`: frontend web para ver tu album, buscar usuarios y comparar cambios.
- `Panini2026DigitalPlugin`: extension para sincronizar el estado desde la pagina del album digital.
- `Dockerfile` y `docker-compose.yml`: entorno listo para Raspberry Pi o cualquier host con Docker.

Los tres proyectos principales estan referenciados como submodulos Git. Este repo stack fija que commit de cada proyecto se usa para deployar.

## Clonar

```bash
git clone --recurse-submodules https://github.com/TU_USUARIO/panini-2026-digital-stack.git
cd panini-2026-digital-stack
```

Si ya lo clonaste sin submodulos:

```bash
git submodule update --init --recursive
```

## Correr con Docker

Desde esta carpeta:

```bash
docker compose up -d --build
```

Abrir:

```text
http://localhost:8787/
http://localhost:8787/health
```

En Raspberry:

```text
http://raspberrypi.local:8787/
```

Ver logs:

```bash
docker compose logs -f
```

Frenar:

```bash
docker compose down
```

Los datos quedan persistidos en un volumen Docker llamado `panini-data`.

## Plugin

En Chrome:

1. Abrir `chrome://extensions`.
2. Activar modo desarrollador.
3. Cargar descomprimida la carpeta `Panini2026DigitalPlugin`.
4. En el popup del plugin, configurar como backend la misma URL del servicio.

Para LAN:

```text
http://raspberrypi.local:8787
```

Para internet, lo ideal es exponer HTTPS con Cloudflare Tunnel, ngrok, Caddy o Nginx:

```text
https://panini.tudominio.com
```

El proxy/tunel debe apuntar internamente a:

```text
http://localhost:8787
```

## Desarrollo local sin Docker

```bash
cd Panini2026DigitalBackend
npm start
```

El backend sirve el Manager desde la carpeta hermana `Panini2026DigitalManager`.

## Subir a GitHub

Crear un repo vacio en GitHub y despues:

```bash
git remote add origin https://github.com/TU_USUARIO/panini-2026-digital-stack.git
git branch -M main
git push -u origin main
```

Luego en la Raspberry:

```bash
git clone --recurse-submodules https://github.com/TU_USUARIO/panini-2026-digital-stack.git
cd panini-2026-digital-stack
docker compose up -d --build
```

## Actualizar submodulos

Para traer lo ultimo de las ramas configuradas:

```bash
git submodule update --remote --merge
git add Panini2026DigitalBackend Panini2026DigitalManager Panini2026DigitalPlugin
git commit -m "Update project submodules"
```
