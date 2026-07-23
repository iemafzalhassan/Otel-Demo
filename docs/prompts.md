# AI Prompt Library for Incident Response

This library contains tested prompts to guide an LLM (equipped with Grafana MCP) through the incident response lifecycle.

## 1. Discovery & Triage
When an alert fires or a dashboard turns red, start here.

- *"I see an anomaly on the Otel Demo Incident dashboard. Can you query the `kube_pod_status_phase` metric to tell me if any pods in the `otel-demo` namespace are failing?"*
- *"We just got a PagerDuty alert for high latency on the `frontend` service. Use MCP to pull the last 15 minutes of traces for `frontend` and summarize the bottleneck."*
- *"Which pod is currently consuming the most CPU in the `otel-demo` namespace?"*

## 2. Root Cause Analysis (RCA)
Once the failing component is identified, dive deeper.

- *"The `valkey-cart` pod is in ImagePullBackOff. Can you describe the pod using Kubernetes context and tell me exactly what image tag it is trying to pull?"*
- *"Look at the logs for the `cartservice` over the last 10 minutes using Loki via MCP. What are the most frequent error messages?"*
- *"Generate a brief Root Cause Analysis (RCA) summary detailing why the checkout flow is failing based on the metrics you just pulled."*

## 3. Remediation & Runbooks
Ask the AI to generate actionable fixes.

- *"Based on your findings that the `cpu-waster` deployment is hogging resources, provide the exact `kubectl` command to safely delete it."*
- *"Generate a step-by-step runbook to recover the Redis deployment from this CrashLoopBackOff state."*
- *"Write an executive summary of this incident that I can post to the `#incidents` Slack channel."*
