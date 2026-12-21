HOST ?= $(shell hostname)
CLI  := locezos --garden $(CURDIR) --host $(HOST)

.PHONY: help link card status bloom bloom-dry weave weave-world prune diff gather seal

help:
	@echo "locezos-blooms — Personal LocezOS garden repository"
	@echo "  make link          Bind this repo as the default garden (~/.config/locezos/garden)"
	@echo "  make card          Show host card"
	@echo "  make status        Inspect drift"
	@echo "  make bloom         Reconcile configs"
	@echo "  make weave         Install new/changed @profile packages"
	@echo "  make weave-world   Full @world upgrade"
	@echo "  make prune         Deselect redundant world entries & depclean"

link:
	@mkdir -p "$(HOME)/.config/locezos"
	@printf '%s\n' "$(CURDIR)" > "$(HOME)/.config/locezos/garden"
	@echo "Linked default LocezOS garden -> $(CURDIR)"

card:
	@$(CLI) card

status:
	@$(CLI) status

bloom:
	@$(CLI) bloom

bloom-dry:
	@$(CLI) bloom --dry-run

weave:
	@$(CLI) weave

weave-world:
	@$(CLI) weave world

prune:
	@$(CLI) prune

diff:
	@$(CLI) diff

gather:
	@$(CLI) gather

seal:
	@$(CLI) seal
