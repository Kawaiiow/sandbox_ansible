
INVENTORY_DIR	= ./inventory/
GROUPS			= all

CORE_PLAYBOOK	= site.yml
VAULT_FILE		?= inventory/group_vars/servers/vault.yml

all:
	ansible-playbook ${CORE_PLAYBOOK}

check:
	ansible-playbook ${CORE_PLAYBOOK} --check

format:
	ansible-lint --fix ${CORE_PLAYBOOK}

ping:
	ansible ${GROUPS} -m ping

graph:
	ansible-inventory --graph

vault-setup:
	@if [ -f "${VAULT_FILE}" ]; then \
		echo "${VAULT_FILE} already exists. Use 'make vault-edit' to modify it."; \
		exit 1; \
	fi
	@mkdir -p "$(dir ${VAULT_FILE})"
	@echo "Creating ${VAULT_FILE}"
	@echo 'Add this inside the editor: vault_become_password: "<your-sudo-password>"'
	ansible-vault create "${VAULT_FILE}"

vault-edit:
	ansible-vault edit "${VAULT_FILE}"

.PHONY: all check format ping graph vault-setup vault-edit
