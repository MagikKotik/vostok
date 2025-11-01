# Hello World API (.NET 8 Minimal API) — prêt pour Render

**Endpoints** :
- `GET /` → `hello world`
- `GET /healthz` → `{ status: "ok", timeUtc: ... }`

## Lancer en local (sans Docker)
```bash
dotnet restore ./src/Hello.Api
dotnet run --project ./src/Hello.Api
# Ouvre http://localhost:5199/  (ou /healthz)
```

## Lancer en local (Docker)
```bash
docker build -t hello-api:dev .
docker run -p 8080:8080 -e PORT=8080 hello-api:dev
# http://localhost:8080/
```

## Déployer sur Render (Free)
1. Pousse ce dossier sur **GitHub**.
2. Sur **Render** → *New* → **Web Service** → connecte le repo.
3. Render détecte le `Dockerfile` et build automatiquement.
4. Une fois déployé, teste : `GET https://<ton-service>.onrender.com/`

### Notes
- **ASPNETCORE_URLS** est défini pour écouter sur le port `PORT` fourni par Render.
- Pas de HTTPS dans l'app : Render termine TLS en frontal (proxy).

Bon déploiement !