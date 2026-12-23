HOST ?= $(shell hostname)
CLI  := locezos --garden $(CURDIR) --host $(HOST)

.PHONY: help link card status context lint verify doctor bloom bloom-diff weave weave-world weave-crossdev prune gather veil

help:
	@echo "locezos-blooms — Personal LocezOS garden repository"
	@echo "  make link            Bind this repo as the default garden (~/.config/locezos/garden)"
	@echo "  make card            Show host card"
	@echo "  make status          Inspect drift"
	@echo "  make context         Emit AI JSON context snapshot"
	@echo "  make lint            Validate profiles, mixins & host.toml manifests"
	@echo "  make verify          Pre-apply lint + dry-run bloom verification gate"
	@echo "  make doctor          Run full system health check"
	@echo "  make bloom           Reconcile declared host.toml onto the live host"
	@echo "  make bloom-diff      Preview dry-run diff without modifying the system"
	@echo "  make weave           Install new/changed @profile packages"
	@echo "  make weave-world     Full @world upgrade"
	@echo "  make weave-crossdev  Provision declared [portage].crossdev toolchains"
	@echo "  make prune           Deselect redundant world entries & depclean"
	@echo "  make gather          Gather zz-autounmask & kernel .config back into repo"
	@echo "  make veil            Inspect encrypted secrets status"

link:
	@mkdir -p "$(HOME)/.config/locezos"
	@printf '%s\n' "$(CURDIR)" > "$(HOME)/.config/locezos/garden"
	@echo "Linked default LocezOS garden -> $(CURDIR)"

card:
	@$(CLI) card

status:
	@$(CLI) status

context:
	@$(CLI) status context --json

lint:
	@$(CLI) doctor lint

verify:
	@$(CLI) doctor verify --no-strict

doctor:
	@$(CLI) doctor

bloom:
	@$(CLI) bloom

bloom-diff:
	@$(CLI) bloom --dry-run --diff

weave:
	@$(CLI) weave

weave-world:
	@$(CLI) weave world

weave-crossdev:
	@$(CLI) weave crossdev

prune:
	@$(CLI) prune

gather:
	@$(CLI) gather

veil:
	@$(CLI) veil status
