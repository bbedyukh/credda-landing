# credda-landing

Sitio público de Credda (credda.app): Astro 7 + Tailwind 4. Mobile first.

```bash
npm install
npm run dev   # http://localhost:4321
```

## Despliegue (Docker)

1. Imagen: `.\build-docker.ps1` compila y publica `ghcr.io/bbedyukh/credda-landing` (privada) con la versión del `package.json`.
2. En el servidor, junto al `docker-compose.yml`: `docker compose pull && docker compose up -d`. Queda en 127.0.0.1:8182.
3. Una sola vez: DNS de `credda.app` y `www.credda.app` al VPS, el sitio de nginx del host
   (`deploy/credda.app.nginx.conf`) y `sudo certbot --nginx -d credda.app -d www.credda.app`.
