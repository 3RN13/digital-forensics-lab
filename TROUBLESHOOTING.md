# Troubleshooting

[Return to setup](README.md#start-the-lab)

| Symptom | Action |
|---|---|
| Docker is unreachable | Start Docker. Check `docker info` and `docker compose version`. Windows users can use PowerShell or enable Docker Desktop integration for their WSL distribution. |
| Permission denied on the Docker socket | On WSL or Linux with approved sudo access, use `DOCKER_SUDO=1 bash setup.sh`. Prefix later Docker commands with `sudo`. |
| PowerShell blocks scripts | Use an approved PowerShell configuration or the integrated WSL terminal. |
| Missing evidence | Run `gh release view v1.0.0-rc.1 -R 3RN13/digital-forensics-lab` and confirm your account can access all six files. For the offline backup, copy the supplied `release-assets/` folder beside `compose.yaml`. It contains `evidence-v4.zip`, `symbols-v4.zip`, `ransomcare4.raw.gz` and the three matching `.sha256` files. |
| Image download fails | Check access to Docker Hub and GHCR. For a disconnected installation, copy the supplied `offline/images-amd64.tar` and `offline/IMAGES.sha256` into the local lab folder's `offline/` directory. Run setup again. |
| Port 8080 is busy | In PowerShell run `$env:LAB_PORT='8081'` then rerun setup. In Bash run `LAB_PORT=8081 bash setup.sh`. Use the printed URL. |
| Apple Silicon | These images target linux/amd64. Check that Docker supports amd64 emulation on the device. |
| Hash or symbol check fails | Stop. Record the failed filename and obtain the correct files. Leave the manifests unchanged. |
| Browser opens but Autopsy is missing | Allow the application to start. Check `docker compose ps -a` and `docker compose logs --tail 60 novnc autopsy`. |
