# Incident: Redis CrashLoopBackOff

## Description
The Redis backend (used by the Cart service) has failed due to a misconfiguration (e.g., pulling a bad or non-existent image tag). This causes a cascading failure where the Cart service cannot read or write data.

## Triggering the Incident
Run the following script to break the Redis deployment:
```bash
make incident
# Select option 2 (Redis CrashLoopBackOff)
```

## Symptoms
1. **Grafana Dashboard**: The "Unhealthy Pods" panel turns RED and increments.
2. **Traces**: High error rates in traces passing through the `cartservice`.
3. **Logs**: `cartservice` logs show connection refused or timeout errors to `valkey-cart`.

## AI Investigation Workflow (Grafana MCP)
**Prompt 1 (Discovery):**
> "The Unhealthy Pods panel just turned red. Check the pod status in the otel-demo namespace and find out why the failing pod is crashing."

**Expected AI RCA:**
The AI will identify the `opentelemetry-demo-valkey` pod in `ImagePullBackOff` or `ErrImagePull` state and pinpoint the bad image tag.

**Prompt 2 (Fix Generation):**
> "What is the exact kubectl command to rollback this deployment to the previous stable state?"

## Resolution
Refer to [Runbook: Redis CrashLoopBackOff](../runbooks/02-redis-crashloop.md) for the manual remediation steps.
