#!/bin/bash
# Script de mirror automático a GitLab
# Se debe configurar la variable de entorno GITLAB_TOKEN con un token de acceso personal de GitLab.

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
GITLAB_TOKEN="${GITLAB_TOKEN:-}"

if [ -z "$GITLAB_TOKEN" ]; then
    echo "Error: Falta la variable de entorno GITLAB_TOKEN."
    echo "Obtén un token en: https://gitlab.com/profile/personal_access_tokens"
    exit 1
fi

GITLAB_REPO="https://oauth2:${GITLAB_TOKEN}@gitlab.com/BENDER_5000/sc_crea_us.git"

cd "$REPO_DIR" || exit 1

# Añadir remote gitlab si no existe
if ! git remote | grep -q "^gitlab$"; then
    git remote add gitlab "$GITLAB_REPO"
fi

# Push mirror (forzar actualización)
git push --mirror gitlab

echo "Mirror a GitLab completado."