
INVENTORY_DIR = ./inventory/
GROUPS = all

ping:
	ansible ${GROUPS} -m ping

inventory-graph:
	ansible-inventory --graph

.PHONY: inventory-ping inventory-graph
