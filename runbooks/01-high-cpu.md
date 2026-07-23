# Runbook: High CPU Spike Mitigation

## 1. Detection
- **Alert**: `HighCPUUsageNode` or visual anomaly on the Grafana Dashboard.
- **Query**: Check `top pods` or Prometheus `container_cpu_usage_seconds_total`.

## 2. Diagnosis
Run the following command to identify the culprit:
```bash
kubectl top pods -n otel-demo --sort-by=cpu
```
*Look for pods consuming excessive CPU (e.g., `cpu-waster`).*

## 3. Mitigation
If the pod is not a legitimate application component, delete the rogue deployment immediately:
```bash
kubectl delete deployment cpu-waster -n otel-demo
```

## 4. Verification
- Verify the pod is terminating: `kubectl get pods -n otel-demo`
- Watch the Grafana dashboard for CPU usage to normalize back to baseline (usually < 0.5 cores total).

## 5. Post-Incident Review (PIR)
- **Root Cause**: An unauthorized or rogue deployment was applied to the cluster.
- **Action Item**: Implement RBAC or OPA Gatekeeper policies to restrict who can create Deployments in the `otel-demo` namespace.
