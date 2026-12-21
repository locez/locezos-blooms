<div align="center">

# 🌸 locezos-blooms ✦

**Declarative Gentoo Garden Powered by [LocezOS](https://github.com/locez/locezos)**

![Gentoo](https://img.shields.io/badge/Gentoo-Cross--Repo%20Profiles-ff9ec7?style=flat-square&logo=gentoo&logoColor=white)
![Arch](https://img.shields.io/badge/Arch-x86__64%20%7C%20aarch64-c8a2ff?style=flat-square)
![Upstream](https://img.shields.io/badge/Engine-locez%2Flocezos-7fe5c8?style=flat-square)

*Where LocezOS seeds bloom into real machines* ✿

</div>

---

## ✦ Garden

| Host | Arch | Role | Active Mixins |
| :--- | :--- | :--- | :--- |
| **`gentoo`** | `x86_64` | Main workstation (Ryzen 9 9950X3D · RTX 5070 Ti + Radeon 610M · ZFS · XanMod · `distccd`) | `base`, `tsshd`, `tools*`, `gentoo-dev`, `dev`, `ai`, `containers`, `embedded`, `desktop-plasma*`, `cjk*`, `input`, `im`, `media*`, `streaming`, `gaming` |
| **`mortis`** | `aarch64` | LAN ARM64 server/SBC (RK3588 · cross-distcc client → `gentoo` · K8s/network stack) | `base`, `tsshd`, `containers` |
| **`oblivionis`** | `x86_64` | Public VPS (4 vCPU · 11 GiB RAM · signed Gentoo `binpkg` · `sshd` + `nftables` + `fail2ban` + `tsshd`) | `binpkg`, `base`, `tsshd`, `tools*`, `hardening` |

> `*` Extended via custom garden mixins in [`profiles/mixins/`](profiles/mixins/) (`tools`, `desktop-plasma`, `cjk`, `media`) that inherit `locezos:mixins/*` via `parent` and add personal tools without polluting upstream.

---

## ✦ How It Works (Cross-Repo Portage Profiles)

`locezos-blooms` keeps personal host configs cleanly decoupled from the upstream [`locez/locezos`](https://github.com/locez/locezos) engine & mixins:

- **`metadata/layout.conf`** declares `masters = gentoo locezos` and `profile-formats = portage-2 profile-set profile-repo-deps profile-default-eapi`.
- Each host profile under **`profiles/hosts/<host>/parent`** inherits directly from upstream mixins across repos:

```text
gentoo:default/linux/amd64/23.0/systemd
locezos:mixins/binpkg
locezos:mixins/base
locezos:mixins/tools
locezos:mixins/hardening
```

- **`hosts/common/repos.conf/locezos-blooms.conf`** registers `/var/db/repos/locezos-blooms` alongside `/var/db/repos/locezos`, synced automatically by `locezos bloom`.

---

## ✦ Quickstart (Or Seed Your Own Garden!)

```bash
# 1. Install the upstream LocezOS CLI (optionally with your own command alias, e.g. NAME=myos)
git clone https://github.com/locez/locezos.git ~/locezos
make -C ~/locezos install

# 2. Clone this garden (or your own fork) and bind it as your default garden
git clone https://github.com/locez/locezos-blooms.git ~/locezos-blooms
make -C ~/locezos-blooms link

# 3. Manage any host from any directory
locezos card
locezos status
locezos bloom
locezos weave
```

### Start your own garden from scratch (recommended)

```bash
# 1. Install the upstream LocezOS CLI (optionally with your own command alias, e.g. NAME=myos)
git clone https://github.com/locez/locezos.git ~/locezos
make -C ~/locezos install NAME=myos

# 2. Seed your own empty garden repository (auto-links ~/.config/locezos/garden)
myos seed ~/myos-blooms

# 3. Scaffold your first host (and optionally add custom mixins under profiles/mixins/<name>/)
myos init --preset server --binhost official
myos bloom && myos weave --sync
```

### Custom Mixins inside Your Garden

You can define your own mixins under `profiles/mixins/<name>/` (independent of upstream `locezos`):
- **Brand-new mixin**: put `packages` / `package.use` / `make.defaults` under `profiles/mixins/homelab/`, then use `../../mixins/homelab` (or `myos init --mixins binpkg,base,homelab`).
- **Extend or override an upstream mixin**: create `profiles/mixins/tools/` with `locezos:mixins/tools` in its `parent` file plus your own additions or `-cat/pkg` exclusions!

### Adding a new machine to your garden

```bash
# Locally on Gentoo:
locezos init my-server --preset server --binhost official

# Or remotely over SSH (even wiping & reinstalling from Debian/Ubuntu):
locezos deploy root@my-server.example.com --preset server
```
