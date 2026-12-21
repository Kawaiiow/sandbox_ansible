
INVENTORY_DIR	= ./inventory/
GROUPS			= all

CORE_PLAYBOOK	= site.yml 

all:
	ansible-playbook ${CORE_PLAYBOOK}

format:
	ansible-lint --fix ${CORE_PLAYBOOK}

ping:
	ansible ${GROUPS} -m ping

graph:
	ansible-inventory --graph

.PHONY: all format ping graph
