# Incident: High CPU Spike

## Description
A rogue process or unexpected traffic spike is consuming significant CPU resources in the cluster, starving legitimate applications of processing power and leading to latency.

## Triggering the Incident
Run the following script to deploy a rogue CPU waster:
```bash
make incident
# Select option 1 (High CPU Spike)
```

## Symptoms
1. **Grafana Dashboard**: The "CPU Usage per Pod" panel spikes significantly (approaching or exceeding 2 cores).
2. **Kubernetes Metrics**: Node CPU utilization triggers alerts.
3. **Application Impact**: Increased latency across microservices due to CPU starvation on the node.

## AI Investigation Workflow (Grafana MCP)
Once you observe the spike, open VS Code and prompt the AI via Grafana MCP:

**Prompt 1 (Discovery):**
> "I see a massive CPU spike on the Grafana incident dashboard for the otel-demo namespace. Can you check which pods are consuming the most CPU right now?"

**Expected AI RCA:**
The AI will query Prometheus/Kubernetes, identify the `cpu-waster` pod, and explain that a non-standard deployment is hoarding CPU requests/limits.

**Prompt 2 (Runbook & Fix):**
> "Generate a quick runbook to mitigate this, and give me the exact kubectl command to execute."

## Resolution
Refer to [Runbook: High CPU Spike](../runbooks/01-high-cpu.md) for the manual remediation steps.
