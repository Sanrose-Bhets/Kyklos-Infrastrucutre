.DEFAULT_GOAL := help
.PHONY: help tf-init tf-plan tf-apply tf-destroy k8-apply ansible-play

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-18s %s\n", $$1, $$2}'

tf-init: ## Initialise Terraform
	cd terraform && terraform init

tf-plan: ## Preview infrastructure changes
	cd terraform && terraform plan

tf-apply: ## Apply infrastructure changes
	cd terraform && terraform apply

tf-destroy: ## Destroy infrastructure changes
	cd terraform && terraform destroy

k8-apply: ## Apply Kubernetes manifests
	kubectl apply -f k8/

ansible-play: ## Run Ansible provisioning playbook
	cd ansible && ansible-playbook playbooks/site.yml
