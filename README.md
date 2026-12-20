# EffectCraft Web on Railway

Self-host the official **EffectCraft Web** (WebAssembly) release on Railway using Nginx.

## Deploy to Railway

1. Upload these files to a new GitHub repository.
2. In Railway, click **New Project** -> **Deploy from GitHub repo** and select this repository.
3. Wait for the Docker build to finish.
4. Go to **Settings** -> **Networking** -> **Generate Domain** to get an HTTPS URL (required for WebGPU & PWA).

## Updating EffectCraft Version

Change `EFFECTCRAFT_VERSION` in `Dockerfile` (or set `EFFECTCRAFT_VERSION` as a build variable in Railway) and redeploy.
