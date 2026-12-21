# AGENTS.md — locezos-blooms Garden Playbook

This repository (`locez/locezos-blooms`, **public**) holds host-specific Gentoo configurations (`gentoo`, `mortis`, `oblivionis`) powered by the upstream [`locez/locezos`](https://github.com/locez/locezos) engine and Portage mixins.

## Public Repository Privacy Rule
- **NEVER** commit secrets, credentials, private keys, tokens, API keys, or backup dumps.
- Only commit public-safe configs under `hosts/{common,<host>}/etc/`.

## Where Things Belong
- **Shared mixins & CLI changes**: belong upstream in `~/locezos` (`locez/locezos`).
- **Custom garden mixins (`profiles/mixins/<name>/`)**: optional garden-specific mixins (or overrides extending `locezos:mixins/<upstream>` via `parent`).
- **Per-host profiles (`profiles/hosts/<host>/`)**:
  - `parent`: composes a Gentoo base profile with cross-repo `locezos:mixins/<name>` (or local `../../mixins/<name>`) entries.
  - `make.defaults`: hardware-specific flags (`CPU_FLAGS_*`, `VIDEO_CARDS`, `L10N`, etc.).
  - `packages` / `package.use` / `package.mask`: host-only package additions/overrides (exclude an inherited mixin package with `-cat/pkg`).
- **Per-host configs (`hosts/<host>/`)**:
  - Thin `/etc/portage/` overrides (`make.conf`, `binrepos.conf/`, `repos.conf/`, `env/`, `package.env/`, `package.accept_keywords/`, `package.use/`).
  - Whitelisted `/etc/` files under `etc/` (preserve `+x` bit for executables).
  - `services` / `user-services` (`-unit` to disable), `eselect`, `crossdev.targets`, and optional tracked `kernel/config` (`gentoo` only).
- **Garden-wide overrides (`hosts/common/`)**:
  - `repos.conf/locezos-blooms.conf` (and any garden-wide `/etc` files overriding upstream `locezos/hosts/common/`).

## Common Commands
- Bind this repo as default garden: `make link` (writes path to `~/.config/locezos/garden`).
- Inspect & apply: `locezos card`, `locezos status`, `locezos bloom [--dry-run]`, `locezos weave [--sync]`, `locezos prune`.
- Gather live changes back into this repo: `locezos gather [all|portage|kernel]`.
