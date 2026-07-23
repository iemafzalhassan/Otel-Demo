#!/bin/bash

# Simple script to generate load against the Astronomy Shop frontend
NAMESPACE=${NAMESPACE:-otel-demo}

echo "Generating load against the frontend service in namespace $NAMESPACE..."

kubectl run load-generator-cli --rm -i --tty --image=alpine/curl --restart=Never -n $NAMESPACE -- \
  /bin/sh -c "while true; do curl -s http://opentelemetry-demo-frontendproxy:8080 > /dev/null; echo 'Request sent...'; sleep 0.5; done"
