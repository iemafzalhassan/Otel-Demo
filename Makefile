.PHONY: help install deploy cleanup dashboard load incident reset demo

# Variables
NAMESPACE ?= otel-demo
HELM_VERSION ?= 0.40.10

help: ## Display this help menu
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

install: ## Install prerequisites (Helm repositories)
	@echo "Adding OpenTelemetry Helm repository..."
	helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
	helm repo update

deploy: ## Deploy the OpenTelemetry Astronomy Shop Demo
	@echo "Creating namespace $(NAMESPACE)..."
	kubectl create namespace $(NAMESPACE) --dry-run=client -o yaml | kubectl apply -f -
	@echo "Deploying Astronomy Shop with optimized values..."
	helm upgrade --install opentelemetry-demo open-telemetry/opentelemetry-demo \
		--namespace $(NAMESPACE) \
		--version $(HELM_VERSION) \
		--values kubernetes/values.yaml
	@echo "Deployment initiated. Use 'kubectl get pods -n $(NAMESPACE) -w' to monitor progress."

dashboard: ## Port-forward the frontend to localhost:8080
	@echo "Port-forwarding frontend to http://localhost:8080..."
	kubectl port-forward svc/opentelemetry-demo-frontendproxy 8080:8080 -n $(NAMESPACE)

load: ## Generate simulated load on the application
	@echo "Triggering load script..."
	bash scripts/generate-load.sh

incident: ## Trigger a random incident from the incident library
	@echo "Triggering an incident..."
	bash scripts/trigger-incident.sh

cleanup: ## Uninstall the demo and remove all resources
	@echo "Uninstalling Astronomy Shop..."
	helm uninstall opentelemetry-demo --namespace $(NAMESPACE) || true
	kubectl delete namespace $(NAMESPACE) --ignore-not-found

reset: cleanup deploy ## Reset the environment (cleanup and deploy fresh)

demo: install deploy ## Run the full setup for a demo
	@echo "Demo setup complete!"
