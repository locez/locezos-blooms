<div align="center">

# 🌸 locezos-blooms ✦

**Personal Declarative Gentoo Garden · Powered by [LocezOS](https://github.com/locez/locezos)**

![Gentoo](https://img.shields.io/badge/Gentoo-Unified%20host.toml-ff9ec7?style=flat-square&logo=gentoo&logoColor=white)
![Arch](https://img.shields.io/badge/Arch-x86__64%20%7C%20aarch64-c8a2ff?style=flat-square)
![Upstream](https://img.shields.io/badge/Engine-locez%2Flocezos-7fe5c8?style=flat-square)

*Where LocezOS seeds bloom into real machines* ✿

</div>

---

## Hosts

| Host | Arch | Role | Manifest |
| :--- | :--- | :--- | :--- |
| **`gentoo`** | `x86_64` | Workstation (9950X3D · RTX 5070 Ti · ZFS · Plasma · `distccd` · `crossdev`) | [`hosts/gentoo/host.toml`](hosts/gentoo/host.toml) |
| **`mortis`** | `aarch64` | LAN ARM64 SBC (RK3588 · `k0s` · `distcc` → `gentoo` · `zram-init`) | [`hosts/mortis/host.toml`](hosts/mortis/host.toml) |
| **`oblivionis`** | `x86_64` | Public VPS (`binpkg` · `hardening` `nftables` · `tsshd`) | [`hosts/oblivionis/host.toml`](hosts/oblivionis/host.toml) |

Custom personal mixin extensions live under [`profiles/mixins/`](profiles/mixins/) (`tools`, `desktop-plasma`, `cjk`, `media`).

---

## Usage

```bash
# Install LocezOS & bind this garden
git clone https://github.com/locez/locezos.git ~/locezos && make -C ~/locezos install
locezos garden clone https://github.com/locez/locezos-blooms.git ~/locezos-blooms

# Inspect, preview & apply
locezos card
locezos bloom --dry-run --diff
locezos weave --bloom --sync
```

To start your own garden from scratch: `locezos seed ~/my-blooms && locezos wish`. See [`AGENTS.md`](AGENTS.md) for the AI maintenance contract.
