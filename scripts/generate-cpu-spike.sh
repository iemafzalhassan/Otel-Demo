#!/bin/bash

NAMESPACE=${NAMESPACE:-otel-demo}

echo "Injecting CPU spike into the cluster..."
cat <<EOF | kubectl apply -n $NAMESPACE -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: cpu-waster
  labels:
    app: cpu-waster
spec:
  replicas: 2
  selector:
    matchLabels:
      app: cpu-waster
  template:
    metadata:
      labels:
        app: cpu-waster
    spec:
      containers:
      - name: cpu-waster
        image: vish/stress
        args:
        - "-cpus"
        - "2"
        resources:
          requests:
            cpu: "1"
          limits:
            cpu: "2"
EOF

echo "CPU waster deployed. Wait a few minutes for the dashboards to reflect the spike."
echo "To resolve this incident, run: kubectl delete deployment cpu-waster -n $NAMESPACE"
