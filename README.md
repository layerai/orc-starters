# ORC starters

Project templates and agent skills for [ORC](https://github.com/layerai/orc), the Open Runtime
for Creatives.

> Status: early, tracking the `orc` engine as it changes.

## Templates

| Template | What it makes |
| --- | --- |
| [`liveops-event-pack`](templates/liveops-event-pack) | A two-week in-game event: one mascot and one tagline, cut into 18 UA videos and 6 store tiles across three targets, three locales and two openings |

Templates route every recipe to the built-in `placeholder` generator, so each one validates, plans
and builds with no account. Route to a real generator plugin when you are ready to generate.

```sh
cp -R templates/liveops-event-pack ~/my-event
orc init ~/my-event
orc plan ~/my-event
orc build -y ~/my-event
orc report ~/my-event -o ~/my-event/report.html
```

`orc report` writes one self-contained HTML page: the project's graph, what the last build did,
lint, tests and previews of every output. Open it in any browser; it needs no server.

## Agent skills

[`skills/orc`](skills/orc/SKILL.md) teaches a coding agent (Claude Code, Codex, Cursor) to install
`orc`, start a project from a template, edit documents by the format's rules, and explain a plan.

For Claude Code, copy the skill into a project or your user skills:

```sh
mkdir -p ~/.claude/skills && cp -R skills/orc ~/.claude/skills/
```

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
