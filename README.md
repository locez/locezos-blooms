<div align="center">

# 🌸 locezos-blooms ✦

**Declarative Gentoo Garden Powered by [LocezOS](https://github.com/locez/locezos)**

![Gentoo](https://img.shields.io/badge/Gentoo-Unified%20host.toml-ff9ec7?style=flat-square&logo=gentoo&logoColor=white)
![Arch](https://img.shields.io/badge/Arch-x86__64%20%7C%20aarch64-c8a2ff?style=flat-square)
![Upstream](https://img.shields.io/badge/Engine-locez%2Flocezos-7fe5c8?style=flat-square)

*Where LocezOS seeds bloom into real machines* ✿

</div>

---

## ✦ Garden

Every host is declaratively defined in a single **`hosts/<host>/host.toml`** manifest compiled deterministically by LocezOS's Cordis Spatiotemporal Microkernel into native Portage profiles, `/etc/portage/`, managed `/etc/` configs, systemd units, and firewall rules — with full reversible add-and-delete convergence (`git revert` + `locezos bloom`).

| Host | Arch | Manifest | Role | Active Mixins |
| :--- | :--- | :--- | :--- | :--- |
| **`gentoo`** | `x86_64` | [`hosts/gentoo/host.toml`](hosts/gentoo/host.toml) | Main workstation (Ryzen 9 9950X3D · RTX 5070 Ti + Radeon 610M · ZFS · XanMod · `distccd` · `crossdev`) | `base`, `tsshd`, `tools*`, `gentoo-dev`, `dev`, `ai`, `containers`, `embedded`, `desktop-plasma*`, `cjk*`, `input`, `im`, `media*`, `streaming`, `gaming` |
| **`mortis`** | `aarch64` | [`hosts/mortis/host.toml`](hosts/mortis/host.toml) | LAN ARM64 server/SBC (RK3588 · cross-distcc client → `gentoo` · `k0s` · `zram-init`) | `base`, `tsshd`, `containers` |
| **`oblivionis`** | `x86_64` | [`hosts/oblivionis/host.toml`](hosts/oblivionis/host.toml) | Public VPS (4 vCPU · signed Gentoo `binpkg` · `sshd` + `hardening` `nftables` + `tsshd`) | `binpkg`, `base`, `tsshd`, `tools*`, `hardening` |

> `*` Extended via custom garden mixins in [`profiles/mixins/`](profiles/mixins/) (`tools`, `desktop-plasma`, `cjk`, `media`) that inherit `locezos:mixins/*` via `parent` and add personal tools without polluting upstream.

---

## ✦ How It Works (Single-File `host.toml` → Native Portage & FHS)

`locezos-blooms` keeps personal host manifests cleanly decoupled from the upstream [`locez/locezos`](https://github.com/locez/locezos) engine & mixins:

- **`metadata/layout.conf`** declares `masters = gentoo locezos` and `profile-formats = portage-2 profile-set profile-repo-deps profile-default-eapi`.
- Each host lives in **`hosts/<host>/host.toml`** (`[host]`, `[hardware]`, `[portage]`, `[services]`, `[network]`, `[etc."..."]`, `[files."/..."]`) — zero generated Portage boilerplate in Git.
- **`locezos bloom`** compiles `host.toml` in ephemeral staging, syncs `/var/db/repos/locezos-blooms`, and reconciles `/etc/portage/`, `/etc/`, systemd units, and `eselect` with SHA-256 ownership & automatic deletion pruning.
- **`hosts/common/repos.conf/locezos-blooms.conf`** registers `/var/db/repos/locezos-blooms` alongside `/var/db/repos/locezos`.

---

## ✦ Quickstart (Or Seed Your Own Garden!)

```bash
# 1. Install the upstream LocezOS CLI (optionally with your own command alias, e.g. NAME=myos)
git clone https://github.com/locez/locezos.git ~/locezos
make -C ~/locezos install

# 2. Clone this garden (or your own fork) and bind it as your default garden
locezos garden clone https://github.com/locez/locezos-blooms.git ~/locezos-blooms

# 3. Inspect, preview & apply from any directory
locezos card
locezos doctor verify --no-strict
locezos bloom --dry-run --diff
locezos bloom
locezos weave --sync
```

### Start your own garden from scratch

```bash
# 1. Install the upstream LocezOS CLI (optionally with your own command alias, e.g. NAME=myos)
git clone https://github.com/locez/locezos.git ~/locezos
make -C ~/locezos install NAME=myos

# 2. Seed your own empty garden repository (auto-links ~/.config/locezos/garden)
myos seed ~/myos-blooms

# 3. Launch the interactive wizard (or scripted scaffold) to generate hosts/<host>/host.toml
myos wish
# or: myos seed host --preset server --binhost official --non-interactive
myos bloom && myos weave --sync
```

### Adding a new machine to your garden

```bash
# Locally on Gentoo (interactive wizard or scripted):
locezos wish my-server
# or: locezos seed host my-server --preset server --binhost official --non-interactive

# Or remotely over SSH (even wiping & reinstalling from Debian/Ubuntu):
locezos garden deploy root@my-server.example.com --preset server
```
