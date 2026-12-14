SHELL := /bin/bash
.PHONY: diagnostics workers backup
diagnostics:
	./scripts/misp-diagnostics.sh
workers:
	./scripts/misp-workers-status.sh
backup:
	./scripts/misp-backup.sh
