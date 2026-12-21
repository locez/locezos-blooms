# Custom Mixins (locezos-blooms)

Create any directory here (`profiles/mixins/<name>/`) to define garden-specific reusable mixins alongside upstream `locezos:mixins/*`.

- Add `packages`, `package.use`, `package.accept_keywords`, or `make.defaults`.
- Optionally add a `parent` file containing `locezos:mixins/<upstream>` to extend or customize an upstream mixin (a same-named directory here overrides the upstream mixin in `locezos init`).
- Reference it in any host's `profiles/hosts/<host>/parent` as `../../mixins/<name>`, or pass `--mixins ...,<name>` to `locezos init`.
