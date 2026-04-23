#!/bin/sh
set -eu
if ! kubectl get namespace kube-system >/dev/null 2>&1; then
  echo "metrics-server-smoketest: skip" >&2
  exit 0
fi
if ! kubectl -n kube-system get deploy metrics-server >/dev/null 2>&1; then
  echo "metrics-server-smoketest: skip (no metrics-server)" >&2
  exit 0
fi
kubectl rollout status deploy/metrics-server -n kube-system --timeout=300s
echo "metrics-server-smoketest: ok" >&2
