# yAdventures

Datapack for Minecraft Java 26.4, meant to be published (data pack format 129).
Written in TypeScript with [Sandstone](https://sandstone.dev) 1.2 (which targets 26.3).

- Source: `src/` (entry `src/index.ts`), config in `sandstone.config.ts`.
- Build: `bun run build > /dev/null 2>&1`, output goes to `.sandstone/output/datapack/`
  (log in `.sandstone/`). `bun run watch` rebuilds on change.
- Typecheck: `bun run typecheck`
- Load test: `scripts/load-test.sh` boots a real 26.4 server with the built pack (needs Java 25).
- Commands must only be emitted inside an `MCFunction` body. Objective names get the
  namespace prefix (`Objective.create('compat')` is `yadventures.compat`); keep them
  stable, existing worlds rely on them.
- CI: `.github/workflows/build.yml` typechecks, builds and load-tests every PR and push to master, and uploads
  the pack as an artifact. `release.yml` (run by hand with a patch/minor/major bump, or on pushing a
  semver tag like `1.2.0` or `v1.2.0`) reruns those jobs, then publishes `yAdventures-<tag>.zip`
  with `.github/release-notes.md` plus the commits since the last version tag.
- Commits: [Conventional Commits](https://www.conventionalcommits.org) (`feat:`, `fix:`, `test:`,
  `ci:`, `docs:`, `chore:`...), checked by commitlint (`commitlint.config.ts`). `bun install` sets up
  [prek](https://prek.j178.dev) hooks (`.pre-commit-config.yaml`): commitlint on each message, file
  checks (actionlint, shellcheck, JSON/YAML, whitespace) on commit and in `prek.yml` in CI, and a
  signature check on push (`check-signed-commit` runs `git verify-commit`, so SSH signing also needs
  `gpg.ssh.allowedSignersFile`); `commitlint.yml` checks pushes to master, PR commits and PR titles (squash merges use the title).
  GitHub doesn't need an allowed-signers file to show commits as verified, but `git verify-commit`
  does. Set it up once for an SSH key:

  ```sh
  mkdir -p ~/.config/git
  echo "$(git config user.email) namespaces=\"git\" $(cat ~/.ssh/id_ed25519.pub)" >> ~/.config/git/allowed_signers
  git config --global gpg.ssh.allowedSignersFile ~/.config/git/allowed_signers
  ```
- Sandstone docs: https://sandstone.dev, and the typed API in `node_modules/sandstone/src`.

## Sources of information

Use these as the references for Minecraft and datapack/resource pack work, and check them
before relying on memory — data-driven mechanics change a lot between versions:

- [datapack.wiki](https://datapack.wiki) — datapack/resource pack guides and concepts
  (commands, functions, recipes, custom items, worldgen, breaking changes between versions).
- [minecraft.wiki](https://minecraft.wiki) — game mechanics and exact file formats
  (e.g. [Data component format](https://minecraft.wiki/w/Data_component_format),
  [Recipe](https://minecraft.wiki/w/Recipe_(Java_Edition)), entity and item pages).

When the two disagree or are vague, prefer minecraft.wiki for exact formats, and confirm
against the game itself (a test server, or the decompiled 26.4 jar) when it matters.
