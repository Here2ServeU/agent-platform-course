SHELL := /usr/bin/env bash
.DEFAULT_GOAL := help

PY      ?= python3
VENV    ?= .venv
BIN     := $(VENV)/bin
IMAGE   ?= harbor-api:local
CHART   := deploy/charts/harbor-api
KIND    ?= harbor
CLOUD   ?=

.PHONY: help setup up down logs test test-integration lint fmt typecheck check \
        chart-lint chart-render tenant kind-up kind-load deploy-local kind-down \
        tf-fmt tf-validate teardown clean

help: ## Show every command
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-18s\033[0m %s\n", $$1, $$2}'

setup: ## Create the virtualenv and install dev tools + git hooks
	$(PY) -m venv $(VENV)
	$(BIN)/pip install -q -r services/api/requirements-dev.txt
	$(BIN)/pre-commit install || true
	@./scripts/check-prereqs.sh || true

up: ## Run the API locally (http://localhost:8080)
	docker compose up --build -d
	@echo "Open http://localhost:8080/api/v1/whereami"

down: ## Stop the local API
	docker compose down

logs: ## Follow local API logs
	docker compose logs -f api

test: ## Unit tests with coverage
	$(BIN)/pytest tests/unit

test-integration: ## Tests against a running service (make up first)
	BASE_URL=$${BASE_URL:-http://localhost:8080} $(BIN)/pytest tests/integration --no-cov

lint: ## Lint and format check
	$(BIN)/ruff check .
	$(BIN)/ruff format --check .

fmt: ## Auto-format Python and Terraform
	$(BIN)/ruff format .
	$(BIN)/ruff check --fix .
	-terraform fmt -recursive infra

typecheck: ## Static type check
	$(BIN)/mypy services/api/app

chart-lint: ## Lint the Helm charts that exist at this lesson's tag
	@set -e; \
	if [ -d $(CHART) ]; then helm lint $(CHART); else echo "skip: no harbor-api chart yet"; fi; \
	if [ -d deploy/charts/tenant ]; then helm lint deploy/charts/tenant -f tenants/alpha.yaml; else echo "skip: no tenant chart yet"; fi

chart-render: ## Render every chart for every cloud and tenant (no cluster needed)
	@set -e; \
	if [ -d $(CHART) ]; then \
	  for v in values-kind values-eks values-aks values-gke; do \
	    printf "harbor-api %-22s " $$v; helm template harbor-api $(CHART) -f $(CHART)/$$v.yaml > /dev/null; echo ok; \
	  done; \
	  printf "harbor-api %-22s " "+serviceMonitor"; helm template harbor-api $(CHART) --set serviceMonitor.enabled=true > /dev/null; echo ok; \
	fi; \
	if [ -d deploy/charts/tenant ]; then \
	  for t in tenants/*.yaml; do \
	    printf "tenant     %-22s " $$(basename $$t .yaml); helm template t deploy/charts/tenant -f $$t > /dev/null; echo ok; \
	  done; \
	  printf "tenant     %-22s " "alpha+externalSecret"; helm template t deploy/charts/tenant -f tenants/alpha.yaml \
	    --set ark.model.apiKeySecret.externalSecret.enabled=true > /dev/null; echo ok; \
	fi

tenant: ## Scaffold a tenant file: make tenant NAME=delta TIER=standard
	./scripts/new-tenant.sh $(NAME) $(TIER)

check: lint typecheck test ## What CI runs for Python (green = 3 checks)
	@echo "✅ lint  ✅ types  ✅ tests"

kind-up: ## Create a local Kubernetes cluster (the practice harbor)
	kind create cluster --name $(KIND) --config deploy/kind/cluster.yaml

kind-load: ## Build the image and load it into kind
	docker build -t $(IMAGE) services/api
	kind load docker-image $(IMAGE) --name $(KIND)

deploy-local: kind-load ## Deploy the API to kind with Helm
	helm upgrade --install harbor-api $(CHART) -f $(CHART)/values-kind.yaml --wait
	@echo "Run: kubectl port-forward svc/harbor-api 8080:80"

kind-down: ## Delete the local cluster
	kind delete cluster --name $(KIND)

tf-fmt: ## Check Terraform formatting
	@if [ -d infra ]; then terraform fmt -check -recursive infra; else echo "skip: no infra yet"; fi

tf-validate: ## Validate every Terraform module and env (no cloud calls)
	@set -e; \
	if [ ! -d infra ]; then echo "skip: no infra yet"; exit 0; fi; \
	for d in infra/modules/* infra/envs/*; do \
	  echo "--- $$d"; terraform -chdir=$$d init -backend=false -input=false > /dev/null; terraform -chdir=$$d validate; \
	done

teardown: ## Destroy a cloud env: make teardown CLOUD=aws|azure|gcp
	./scripts/teardown.sh $(CLOUD)

clean: ## Remove local caches
	rm -rf .pytest_cache .mypy_cache .ruff_cache .coverage htmlcov
