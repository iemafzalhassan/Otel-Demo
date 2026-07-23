#!/bin/bash

NAMESPACE=${NAMESPACE:-otel-demo}

echo "Breaking Redis (valkey-cart) to cause CrashLoopBackOff..."

# Patch the valkey-cart deployment to use a non-existent image
kubectl set image deployment/opentelemetry-demo-valkey valkey=valkey:invalid-tag-to-break-stuff -n $NAMESPACE

echo "Redis deployment is now broken. The cart service will start failing."
echo "To resolve this incident, run: kubectl rollout undo deployment/opentelemetry-demo-valkey -n $NAMESPACE"
