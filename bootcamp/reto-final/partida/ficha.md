# Ficha de misión — Acuario

| Dato | Valor |
|---|---|
| Dominio | Acuario |
| Identificador (slug) | `acuario` |
| Base de datos | `acuario` |
| Usuario dueño de la base | `acuario_app` |
| Contraseña de la base | está en `compose.yaml` (misión 6: sácala de ahí) |
| Tu app a través del proxy | http://acuario.localhost:8705 |
| Marcador web | http://marcador.localhost:8705 |
| Registro de imágenes | `localhost:9705` |
| Rol de respaldo (misión 6) | `respaldo_acuario` |
| Repositorio restic (misión 6) | `respaldos/restic` (contraseña: `RESTIC_PASSWORD` en `.env`) |
| Rotación de logs (misión 8) | `max-size: 20m`, `max-file: 2` |
| Incidente del runbook (misión 8) | el disco del servidor está al 95 % |
