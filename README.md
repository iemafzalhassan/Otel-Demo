<div align="center">
  <img src="https://github.com/user-attachments/assets/6af5baa8-a086-4c31-8f1f-671642299865" alt="Grafana Labs" width="50"/>
  <h1>Grafana MCP: AI-Powered Incident Response</h1>
  <p><strong>A Flagship Open Source Reference Implementation for Cloud-Native Chaos & AI Resolution</strong></p>
  
  [![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE)
  [![OpenTelemetry](https://img.shields.io/badge/OpenTelemetry-0.40.10-blueviolet.svg)](https://opentelemetry.io/)
  [![Grafana MCP](https://img.shields.io/badge/Grafana%20MCP-Ready-orange.svg)](https://grafana.com)
</div>

---

> **Note**: This repository contains the exact configuration and runbooks presented at the *Grafana & Friends Mumbai Meetup*. 

## 📖 The Story

An e-commerce application is deployed. Telemetry is flowing. Dashboards are green.  
Suddenly, a massive CPU spike hits the cluster. Latency skyrockets. Alerts fire.

Instead of manually digging through dozens of panels and logs, the engineer opens VS Code. Using the **Grafana MCP (Model Context Protocol)**, they ask their AI assistant:
> *"I see a massive CPU spike on the Grafana incident dashboard. Can you check which pods are consuming the most CPU right now?"*

The AI natively queries Prometheus via Grafana, identifies the rogue process, reads the Kubernetes logs, and instantly generates a Root Cause Analysis (RCA), a Runbook, and the exact `kubectl` command to mitigate the disaster.

**This repository gives you everything you need to replicate that exact story.**

## ✨ Features
- **End-to-End Observability**: Pre-configured Helm values for the OpenTelemetry Astronomy Shop, routing OTLP to Grafana Alloy.
- **Chaos Engineering**: Built-in `Makefile` scripts to intentionally break your cluster (CPU spikes, CrashLoops).
- **AI Prompt Library**: Tested prompts for triaging, diagnosing, and mitigating incidents via Grafana MCP.
- **Enterprise Runbooks**: Professional Markdown runbooks for every simulated incident.
- **Pre-built Dashboards**: A custom `dashboard.json` that turns red when the cluster breaks and green when the AI fixes it.

## 🏗️ Architecture

```mermaid
graph LR
    App[Astronomy Shop] -- OTLP --> Alloy[Grafana Alloy]
    Alloy -- Metrics --> Prom[(Prometheus)]
    Alloy -- Logs --> Loki[(Loki)]
    Alloy -- Traces --> Tempo[(Tempo)]
    Grafana[Grafana] --> Prom & Loki & Tempo
    VSCode[IDE + AI] -- MCP --> Grafana
```
*(For a deeper dive, see [Architecture Overview](architecture/overview.md))*

## 🚀 Quick Start

Ensure you have a Kubernetes cluster (`kind`, `minikube`, or AKS), `kubectl`, and `helm` installed.

```bash
# 1. Clone the repository
git clone https://github.com/iemafzalhassan/Otel-Demo.git
cd Otel-Demo

# 2. Add Helm repos & Deploy the application
make demo

# 3. Port-forward the frontend to view the shop
make dashboard
```

## 💥 Breaking Things (The Fun Part)

Once the application is running and your Grafana dashboards are green, it's time to break it.

```bash
# Trigger an incident (e.g., High CPU Spike or Redis CrashLoop)
make incident
```

Head over to your Grafana Dashboard. You will see the panels turn **RED**. Now, open your IDE and use the [Grafana MCP Setup](docs/mcp-setup.md) to ask the AI to fix it! 

Need inspiration? Check out the [AI Prompt Library](docs/prompts.md).

## 📂 Repository Structure

- `kubernetes/` - Optimized Helm values for the Otel Demo.
- `scripts/` - Bash scripts for load generation and chaos engineering.
- `incidents/` - Detailed descriptions of each simulated incident.
- `runbooks/` - Actionable mitigation steps for incidents.
- `grafana/` - Pre-built dashboard JSON models.
- `docs/` - Guides for setting up MCP and interacting with the LLM.

## 🤝 Contributing
We welcome contributions! Have a cool idea for a new incident scenario? Want to improve a runbook? See our [Contributing Guide](CONTRIBUTING.md) and open a PR.

## 📄 License
This project is licensed under the [Apache License 2.0](LICENSE).
