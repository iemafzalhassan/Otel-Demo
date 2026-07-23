# Contributing to Grafana MCP Otel-Demo

First off, thank you for considering contributing to this repository! It's people like you that make the open-source community such an amazing place to learn, inspire, and create.

## Getting Started

1. **Fork the repository** on GitHub.
2. **Clone your fork** locally.
3. Create a **feature branch**: `git checkout -b feature/my-new-feature`
4. Commit your changes: `git commit -m 'feat: add some feature'`
5. Push to the branch: `git push origin feature/my-new-feature`
6. Submit a **Pull Request**.

## Guidelines

- **Code Quality**: Ensure your scripts and manifests follow standard Kubernetes and shell script best practices.
- **Documentation**: If you add a new incident scenario, please document the symptoms, expected metrics, and runbook in the `/incidents` folder.
- **Testing**: Test your changes using the provided `Makefile` targets on a local kind/minikube cluster before submitting a PR.
- **Commit Messages**: Follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/).

## Raising Issues

If you find a bug or have a feature request, please use the issue templates provided in this repository. 

- Provide as much context as possible.
- Include logs, screenshots, and reproduction steps where applicable.

Thank you!
