# AGENTS.md — locezos-blooms AI Declarative Playbook

This repository (`locez/locezos-blooms`, **public**) is the personal LocezOS garden holding all hosts (`gentoo`, `mortis`, `oblivionis`) and personal garden mixins (`profiles/mixins/`), powered by the upstream [`locez/locezos`](https://github.com/locez/locezos) Cordis Spatiotemporal Microkernel engine (`~/locezos`).

> **Single Source of Truth**: Every host is defined completely in its single file **`hosts/<host>/host.toml`** (plus optional `kernel/config`, `source`-referenced large assets, `veil.pub`, `secrets/*.age`, and Portage's `zz-autounmask` inbox). `locezos bloom` compiles `host.toml` deterministically in ephemeral staging and converges **both additions and deletions** via `/var/lib/locezos/effects.json`.

## Hosts in This Garden

| Host | Arch | Manifest | Role |
| :--- | :--- | :--- | :--- |
| **`gentoo`** | `amd64` | `hosts/gentoo/host.toml` | Main workstation (Ryzen 9 9950X3D · RTX 5070 Ti + Radeon 610M · ZFS · XanMod · KDE Plasma · `distccd` · `crossdev`) |
| **`mortis`** | `arm64` | `hosts/mortis/host.toml` | LAN ARM64 SBC/server (RK3588 · `k0s` · `distcc` client → `gentoo` · `zram-init`) |
| **`oblivionis`** | `amd64` | `hosts/oblivionis/host.toml` | Public VPS (4 vCPU · signed Gentoo `binpkg` · `hardening` `nftables` + `tsshd`) |

Custom garden mixins extending upstream `locezos:mixins/*` live in `profiles/mixins/{tools,desktop-plasma,cjk,media}/` (registered in `profiles/mixins.toml`).

## 3-Rule AI Editing Contract (Zero Mistakes, Zero Omissions)

1. **Rule 1 — Semantic Intent → Semantic Section in `hosts/<host>/host.toml`**
   - Express distro-agnostic OS intent in `[host]` (`arch`, `mixins`), `[hardware]` (`cpu_flags`, `video_cards`, `input_devices`, `make_jobs`), `[services]` (`enable`/`disable`/`user_enable`/`user_disable`), `[system]`, `[users.<name>]`, `[network]`, `[storage]`; express ALL Portage/Gentoo semantics (`base_profile`, `binhost`, `mirror`, `emerge_jobs`, `v3`, `l10n`, `packages`, `exclude`, `overlays`, `use`, `keywords`, `mask`, `make_conf`, `make_defaults`, `crossdev`, `eselect`) in `[portage]`.
   - Hardware flags (`cpu_flags`, `video_cards`, `input_devices`) belong in `[hardware]` (auto-compiled with `"-* "` reset prefix). Only **incremental** profile appends that must NOT reset parent defaults (e.g. `INPUT_DEVICES = "wacom"` on `gentoo`, which appends to Plasma's `libinput`) belong in `[portage.make_defaults]` — **never duplicate a `[hardware]` / `[portage].l10n` variable in `[portage.make_defaults]`**.
2. **Rule 2 — Any Config File → `[etc."..."]` or `[files."/..."]` (NEVER Untracked Loose Files)**
   - Declare **every** managed config file under `/etc`, `/etc/portage/{env,package.env,sets.conf,smart-live-rebuild.conf,patches,postsync.d,...}`, `/boot/loader`, or `/usr/local` in `host.toml` via `[etc."<rel>"]` (including `[etc."portage/..."]`) or `[files."/<abs>"]`.
   - Use inline `content` for concise UTF-8 files (`<= 16` lines & `<= 1 KiB`), and host-relative `source = "etc/..."` for large, binary, or script files (`.tmpl` and octal `mode` supported).
   - **Never** leave loose unmanaged config files under `hosts/<host>/etc/` or `hosts/<host>/env/` outside `host.toml`. Removing an entry from `host.toml` automatically prunes the file on disk (protecting `KEEP_MODIFIED` edits).
3. **Rule 3 — Always Close the Loop**
   - **Before editing**: read `locezos -H <host> status context --json` (or read `hosts/<host>/host.toml` directly).
   - **After editing**: run `locezos -H <host> doctor verify --no-strict` (or `locezos doctor lint` — **0 errors mandatory**) AND `locezos -H <host> bloom --dry-run --diff` before asking the human to apply `locezos bloom`.

## Decision Table (Change → Exact Target → Verify)

| What you want to change | Exact location | Verify |
| :--- | :--- | :--- |
| Add/remove mixin across a host | `hosts/<host>/host.toml` → `[host].mixins` (or `locezos mix add/rm`) | `locezos -H <h> doctor verify --no-strict` + `bloom --dry-run --diff` |
| Add/exclude host-only package | `[portage].packages` / `[portage].exclude` (never prefix `-` in `exclude`) | `locezos -H <h> doctor verify --no-strict --weave` |
| Per-package USE / keyword / mask | `[portage.use]`, `[portage.keywords]`, `[portage].mask` | `locezos -H <h> doctor verify --no-strict --weave` |
| Overlay (Git/Rsync, `"auto"`, or local) | `[portage.overlays]` (e.g. `crossdev = "local"`, `guru = "auto"`, or URI) | `locezos -H <h> bloom portage --dry-run --diff` |
| Crossdev toolchains (`weave crossdev`) | `[portage].crossdev = ["--stable --ov-output ..."]` | `locezos -H <h> weave crossdev --dry-run` |
| Compiler flags / `make.conf` override | `[portage.make_conf]` (only keys differing from `[hardware]` defaults) | `locezos -H <h> bloom portage --dry-run --diff` |
| Portage `env/`, `package.env/`, `sets.conf`, `patches/`, `bashrc`, … | `[etc."portage/<rel>"]` or `[files."/etc/portage/<rel>"]` | `locezos -H <h> bloom portage --dry-run --diff` |
| Any `/etc/*` config file | `[etc."<rel>"]` (`content` ≤16L or `source = "etc/..."`, optional `mode`) | `locezos -H <h> bloom etc --dry-run --diff` |
| `/boot/loader/*` or `/usr/local/*` file | `[files."/boot/loader/..."]` or `[files."/usr/local/..."]` | `locezos -H <h> bloom etc --dry-run --diff` |
| Portage profile, binhost, mirror, `v3`, `l10n`, `eselect` | `[portage]` (`base_profile`, `binhost`, `mirror`, `emerge_jobs`, `v3`, `l10n`, `[portage.eselect]`) | `locezos -H <h> bloom --dry-run --diff` |
| Systemd services | `[services]` (`enable`, `disable`, `user_enable`, `user_disable`) | `locezos -H <h> bloom services --dry-run` |
| Firewall ports (`hardening` mixin) | `[network]` (`ssh_port`, `open_tcp_ports`, `open_udp_ports`, `forward_policy`) | `locezos -H <h> bloom etc --dry-run --diff` |
| Hostname / TZ / locale / users / TRIM | `[system]`, `[users.<name>]`, `[storage]` (`trim = true\|false`) | `locezos -H <h> bloom --dry-run --diff` |
| Fleet-wide personal mixin change | `profiles/mixins/<name>/` (or upstream `~/locezos/profiles/mixins/` if universal) | `locezos doctor lint` |
| Encrypted secrets | `locezos -H <h> veil seal <name>` (`hosts/<h>/secrets/<name>.age` + `veil.pub`) | `locezos -H <h> veil status` |

## Anti-Mistake Guardrails (Never Violate)
- **No owner collisions**: Never target `/etc/portage/make.conf`, `/etc/portage/binrepos.conf/gentoo.conf`, `/etc/portage/repos.conf/<declared>.conf`, or `/etc/portage/package.accept_keywords/00-overlays` in `[etc]`/`[files]` — edit `[portage]` instead (`doctor lint` rejects collisions).
- **Protected system paths**: Never target `make.profile`, `gnupg`, `zz-autounmask`, `/etc/gitconfig`, or paths outside safe allowlist roots (`/etc`, `/boot/loader`, `/usr/local`).
- **Portage syntax**: Never use `*/*` wildcards or `USE_EXPAND:` colons in `[portage.use]`; put `USE_EXPAND` flags in `[hardware]` or `[portage.make_defaults]`, and repo wildcards (`*/*::locez = "~amd64"`) in `[portage.keywords]`.
- **Public repo privacy**: **NEVER** commit secrets, credentials, private keys (`veil.key`, `id_*`, `AGE-SECRET-KEY-*`), tokens, or backup dumps. *(Intentional exception in this garden: `gentoo`'s `distccd` allowlist and `mortis`'s `distcc/hosts` intentionally keep plaintext `192.168.1.x` LAN entries; `doctor lint` reports 2 RFC1918 warnings for those, while **0 errors** is strictly required.)*
- **Minimal-intent services**: Declare only host-specific units in `[services].enable`. Do not duplicate services already enabled by active mixins (`base`, `desktop-plasma`, `hardening`) or systemd vendor presets (e.g. Gentoo's `50-zfs.preset` owns `zfs-import-cache`/`zfs-mount`/`zfs-zed` — declaring top-level `zfs.target` is enough).
- **Remote-session safety**: `bloom` persists `managed-services.json` / `effects.json` before stopping orphan services and never passes `--now` when disabling `sshd`/`ssh`/`tailscaled`/`tsshd`/`systemd-networkd`/`NetworkManager`.
- **Never touch upstream here**: CLI/engine/upstream-mixin changes belong in `~/locezos`, not `~/locezos-blooms`.

## Common Commands
- Bind default garden: `make link` (writes path to `~/.config/locezos/garden`).
- AI snapshot & pre-apply gate: `locezos status context --json`, `locezos doctor verify --no-strict`.
- Preview & apply: `locezos bloom --dry-run --diff`, `locezos bloom`, `locezos weave [--sync]`, `locezos weave crossdev`, `locezos prune`.
- Gather live changes back: `locezos gather [all|portage|kernel]`.
- Rollback config: `git revert <commit> && locezos bloom` (Git is the sole source of truth).
