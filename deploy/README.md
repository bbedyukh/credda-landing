# Despliegue de la landing (credda.app)

La landing es estática: `npm run build` genera `dist/` y el nginx del VPS la sirve. No hay contenedor.

## Una sola vez

1. **DNS**: registros `A` de `credda.app` y `www.credda.app` hacia la IP del VPS.
2. **Carpeta y sitio de nginx** en el VPS:

   ```bash
   sudo mkdir -p /var/www/credda-landing
   sudo cp credda.app.nginx.conf /etc/nginx/sites-available/credda.app
   sudo ln -s /etc/nginx/sites-available/credda.app /etc/nginx/sites-enabled/
   sudo nginx -t && sudo systemctl reload nginx
   ```

3. **Primer despliegue** desde Windows: `.\deploy.ps1 -Server usuario@host-del-vps`.
4. **Certificado** (cuando el DNS ya resuelva): `sudo certbot --nginx -d credda.app -d www.credda.app`.

## Cada vez que cambia la landing

```powershell
.\deploy.ps1 -Server usuario@host-del-vps
```

La versión anterior queda en `/var/www/credda-landing.prev` por si hay que volver atrás.
