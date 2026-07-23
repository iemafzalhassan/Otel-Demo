# Architecture Overview

This project simulates a modern, cloud-native observability stack integrated with AI for incident response.

## Core Flow

```mermaid
graph TD
    %% Application Layer
    subgraph "Kubernetes Cluster (otel-demo)"
        App[Astronomy Shop Microservices]
        OtelCol[OpenTelemetry Collector]
    end

    %% Telemetry Pipeline
    subgraph "Observability Stack (monitoring)"
        Alloy[Grafana Alloy]
        Prometheus[(Prometheus)]
        Loki[(Loki)]
        Tempo[(Tempo)]
        Grafana[Grafana Dashboards]
    end

    %% AI Integration
    subgraph "Local Developer Machine"
        VSCode[VS Code / IDE]
        MCP[Grafana MCP Server]
        LLM((AI Assistant / LLM))
    end

    %% Data Flow
    App -- "OTLP Traces, Metrics, Logs" --> OtelCol
    OtelCol -- "OTLP" --> Alloy
    
    Alloy -- "Metrics" --> Prometheus
    Alloy -- "Logs" --> Loki
    Alloy -- "Traces" --> Tempo

    Grafana -- "Queries" --> Prometheus
    Grafana -- "Queries" --> Loki
    Grafana -- "Queries" --> Tempo

    %% AI Flow
    VSCode -- "Context/Prompts" --> LLM
    VSCode -- "Queries via MCP" --> MCP
    MCP -- "API Requests" --> Grafana
    
    classDef k8s fill:#326ce5,stroke:#fff,stroke-width:2px,color:#fff;
    classDef grafana fill:#F47A20,stroke:#fff,stroke-width:2px,color:#fff;
    classDef ai fill:#10a37f,stroke:#fff,stroke-width:2px,color:#fff;
    
    class App,OtelCol k8s;
    class Alloy,Prometheus,Loki,Tempo,Grafana,MCP grafana;
    class LLM,VSCode ai;
```

## How It Works

1. **The Application**: The OpenTelemetry Astronomy Shop demo runs in the `otel-demo` namespace, generating synthetic traffic and emitting OTLP telemetry.
2. **The Pipeline**: Telemetry is routed through a local OpenTelemetry Collector to Grafana Alloy, which acts as the unified telemetry pipeline, writing data to Prometheus (Metrics), Loki (Logs), and Tempo (Traces).
3. **The Brain**: Grafana visualizes this data. When an incident occurs, the engineer uses an LLM (via VS Code and the Grafana MCP Server) to query Grafana natively.
4. **The Resolution**: The AI correlates metrics, logs, and traces to generate an RCA, suggest a runbook, and provide the exact `kubectl` commands to fix the issue.
