# Runbook: Redis CrashLoopBackOff Recovery

## 1. Detection
- **Alert**: `KubePodCrashLooping` or "Unhealthy Pods" panel on the Grafana Dashboard turns RED.
- **Symptoms**: Cart service throws HTTP 500s or fails to load items.

## 2. Diagnosis
Check the failing pods:
```bash
kubectl get pods -n otel-demo | grep -i valkey
```
If it shows `ImagePullBackOff` or `ErrImagePull`, describe the pod to see the exact error:
```bash
kubectl describe pod -l app.kubernetes.io/name=valkey -n otel-demo
```
*Look for "Failed to pull image 'valkey:invalid-tag-to-break-stuff'".*

## 3. Mitigation (Rollback)
Roll back the deployment to the previous known-good state:
```bash
kubectl rollout undo deployment/opentelemetry-demo-valkey -n otel-demo
```

## 4. Verification
- Verify the new pod is running: `kubectl get pods -n otel-demo -w`
- Refresh the Astronomy Shop UI and verify that the shopping cart functions correctly.

## 5. Post-Incident Review (PIR)
- **Root Cause**: An invalid image tag was pushed to the deployment.
- **Action Item**: Implement GitOps (e.g., ArgoCD) with strict CI/CD image validation to prevent invalid tags from being applied to the cluster.
