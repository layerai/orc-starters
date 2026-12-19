# ORC starters

Project templates for [ORC](https://github.com/layerai/orc), the Open Runtime
for Creatives.

> Status: early, tracking the `orc` engine as it changes.

## Templates

| Template | What it makes |
| --- | --- |
| [`liveops-event-pack`](templates/liveops-event-pack) | A two-week in-game event: one mascot and one tagline, cut into 18 UA videos and 6 store tiles across three targets, three locales and two openings |

Templates route every recipe to the built-in `placeholder` generator, so each one validates, plans
and builds with no account. Route to a real generator plugin when you are ready to generate.

Each release attaches every template as `<name>.tar.gz`, its files at the archive's root:

```sh
mkdir -p ~/my-event
curl -fsSL https://github.com/layerai/orc-starters/releases/latest/download/liveops-event-pack.tar.gz | tar -xz -C ~/my-event
orc init ~/my-event
orc plan ~/my-event
orc build -y ~/my-event
orc report ~/my-event -o ~/my-event/report.html
```

`orc report` writes one self-contained HTML page: the project's graph, what the last build did,
lint, tests and previews of every output. Open it in any browser; it needs no server.

## With a coding agent

Paste this into a coding agent that can run commands (Claude Code, Codex, Cursor):

```text
Set up ORC for me: read https://opencreativeruntime.com/agents.md and follow it.
```

It installs `orc` and starts a project from the latest release of these templates. The guide and
the [orc skill](https://github.com/layerai/orc/tree/main/skills/orc) agents use for ORC work live
in [layerai/orc](https://github.com/layerai/orc), next to the CLI they describe.

## Keeping templates valid

Every template must pass `orc validate` and `orc build` with the current engine. Before
committing:

```sh
for t in templates/*/; do orc validate "$t" && orc plan "$t"; done
```

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md). Every commit needs a DCO sign-off (`git commit -s`), and
everyone follows the [Code of Conduct](CODE_OF_CONDUCT.md). Report security issues privately, as
[SECURITY.md](SECURITY.md) describes.

## License

[Apache License 2.0](LICENSE). Copyright 2026 Layer AI, Inc.
