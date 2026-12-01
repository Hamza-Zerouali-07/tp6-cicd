#!/usr/bin/env bash
set -euo pipefail
TAG=$(git rev-parse --short HEAD 2>/dev/null || date +%s)
PF=""
trap '[ -z "$PF" ] || kill "$PF" 2>/dev/null || true' EXIT
echo "== 1. Tests =="; (cd flask-app && python -m pytest -q)
echo "== 2. Construction =="; docker build -t flask-app:$TAG flask-app
echo "== 3. Chargement kind =="; kind load docker-image flask-app:$TAG --name tp6
echo "== 4. Déploiement =="; helm upgrade --install flask flask-chart -n tp6-ci --create-namespace \
  --set image.tag=$TAG --wait --timeout 120s
echo "== 5. Test de fumée =="
kubectl -n tp6-ci port-forward svc/flask 9090:80 > /dev/null & PF=$!
sleep 3
curl -fs http://localhost:9090/health
echo "Pipeline OK : flask-app:$TAG déployée"
