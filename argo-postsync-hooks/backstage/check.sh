#!/bin/sh
# Roll out workloads in $TARGET_NS (skip if namespace missing).
set -eu
NS="${TARGET_NS:?}"
if ! kubectl get namespace "$NS" >/dev/null 2>&1; then
  printf '%s: skip (no namespace %s)\n' "${JOB_NAME:-smoketest}" "$NS" >&2
  exit 0
fi
printf '%s: rollout in %s\n' "${JOB_NAME:-smoketest}" "$NS" >&2
for _d in $(kubectl -n "$NS" get deploy -o name 2>/dev/null || true); do
  kubectl rollout status "$_d" -n "$NS" --timeout=300s
done
for _s in $(kubectl -n "$NS" get statefulset -o name 2>/dev/null || true); do
  kubectl rollout status "$_s" -n "$NS" --timeout=300s
done
for _a in $(kubectl -n "$NS" get daemonset -o name 2>/dev/null || true); do
  kubectl rollout status "$_a" -n "$NS" --timeout=300s
done
printf '%s: ok\n' "${JOB_NAME:-smoketest}" >&2
