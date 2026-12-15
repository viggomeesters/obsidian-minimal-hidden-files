# Contributing

Keep changes small and native to Obsidian's File Explorer behavior.

- Do not add a custom sidebar, tree browser, dashboard, or preview UI.
- Avoid runtime dependencies.
- Keep `.obsidian`, `.trash`, and `.git` excluded unless a future release documents and tests a different safety model.
- Run `./scripts/check.sh` before submitting changes.

## Local check

```bash
npm ci
./scripts/check.sh
```

`./scripts/check.sh` is the one local check: manifest and version rules, a clean `npm ci`, build (type check included), tests, Obsidian lint, bundle and privacy scans. It needs Node with npm and `jq`, and checks the working tree, so commit or stash first. Enable the pre-push hook once per clone:

```bash
git config core.hooksPath .githooks
```

After publishing a release, `./scripts/check.sh --release` (needs `gh`) verifies it: tag without `v`, not a draft, the assets and the manifest version.
