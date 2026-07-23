# OpenTelemetry Astronomy Shop Demo

Welcome to the companion repository for the **"From Alert to Action - Grafana MCP Talk"**!

This repository contains the presentation deck and the exact, optimized configurations needed to replicate the OpenTelemetry Astronomy Shop demo in your own environment. 

By following this guide, you will deploy a microservices-based e-commerce application (Astronomy Shop) instrumented with OpenTelemetry, and route all its traces, metrics, and logs to Grafana Cloud via Grafana Alloy.

## 📂 Repository Contents
- **`presentation/`**: Contains the slides from the talk.
- **`manifests/values.yaml`**: The optimized Helm configuration file. It explicitly sets `OTEL_SERVICE_NAME` to fix crash-loops, disables heavy components (like `loadgenerator` and `opensearch`) to save memory, and configures the OpenTelemetry Collector to forward data to Grafana Alloy.

## 📋 Prerequisites
To deploy this demo, you will need:
1. A running Kubernetes cluster (e.g., Minikube, kind, AKS, EKS, GKE).
2. `kubectl` installed and configured to communicate with your cluster.
3. `helm` installed on your local machine.
4. (Optional but recommended) Grafana Alloy deployed in the `monitoring` namespace (or update the endpoint in `values.yaml` to point to your telemetry backend).

## 🚀 Deployment Instructions

We will deploy the application using the official OpenTelemetry Helm chart, but we will override the default settings with our optimized `values.yaml`.

### Step 1: Add the OpenTelemetry Helm Repository
First, add the official OpenTelemetry Helm repository to your local Helm client:

```bash
helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
helm repo update
```

### Step 2: Create a Namespace
Create a dedicated namespace for the demo to keep things isolated:

```bash
kubectl create namespace otel-demo
```

### Step 3: Deploy the Astronomy Shop
Run the following `helm install` command from the root of this repository to deploy the application using our custom values:

```bash
helm install opentelemetry-demo open-telemetry/opentelemetry-demo \
  --namespace otel-demo \
  --version 0.40.10 \
  --values manifests/values.yaml
```

*Note: We lock the version to `0.40.10` to ensure compatibility with these specific values.*

### Step 4: Verify the Deployment
It may take a few minutes for all the microservices to pull their images and start. You can watch the progress using:

```bash
kubectl get pods -n otel-demo -w
```

Once all pods are in the `Running` state, the application is fully deployed!

### Step 5: Access the Frontend
To view the Astronomy Shop in your browser, set up a port forward to the frontend service:

```bash
kubectl port-forward svc/opentelemetry-demo-frontendproxy 8080:8080 -n otel-demo
```
Now, open your browser and navigate to `http://localhost:8080`.

## 🔄 Making Changes
If you modify `manifests/values.yaml` (for example, to point the OTLP endpoint to a different receiver), you can apply the changes using `helm upgrade`:

```bash
helm upgrade opentelemetry-demo open-telemetry/opentelemetry-demo \
  --namespace otel-demo \
  --version 0.40.10 \
  --values manifests/values.yaml
```

## 🧹 Cleanup
When you are done with the demo, you can easily remove all resources by running:

```bash
helm uninstall opentelemetry-demo --namespace otel-demo
kubectl delete namespace otel-demo
```
