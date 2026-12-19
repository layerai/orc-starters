---
name: orc
description: Install the orc CLI (ORC, the Open Runtime for Creatives) and start, edit, validate, plan, build and publish an ORC creative project. Use when the user wants to set up orc, start a creative project from a template, add an entity, copy, feed, asset, deliverable or variant axis, or understand why orc plans to rebuild something.
---

# Working with ORC projects

ORC describes a creative project as YAML documents in a directory. The `orc` CLI validates the
project, plans what changed since the last build, builds only that, and records the result in the
project's state (`.orc/` by default). `orc.lock`, committed with the project, pins its plugins,
target specs and feed snapshots.

## Install

1. On macOS or Linux with Homebrew: `brew trust layerai/tap`, then `brew install layerai/tap/orc`.
   Homebrew loads casks only from taps the user trusts, so ask before trusting the tap.
2. Otherwise, download a binary from https://github.com/layerai/orc/releases, or, with Go 1.27 or
   newer, `go install github.com/layerai/orc/cmd/orc@latest`. Do not install a toolchain without
   asking.
3. Check: `orc --version`.

## Start a project

1. Copy a template from this repository's `templates/` into the user's chosen directory. Ask
   which template fits when it is not obvious:
   - `liveops-event-pack`: a mascot and a tagline cut into UA videos and store tiles.
   - `social-teaser` (local): one key art animated into a short clip for Reels and TikTok.
   - `character-sheet` (local): a character's references drawn into views and poses.
   - `app-store-screenshots` (local): captioned App Store and Google Play screenshots.
   - `liveops-event-pack-local` (local): `liveops-event-pack` generated for real, without audio.
2. Rename the project in `project.yaml` and replace the example entities, copy and references
   with the user's own.
3. Run `orc init <dir>`, then `orc validate <dir>` and `orc plan <dir>`. A project that declares
   plugins needs the user's approval first: see [Approving plugins](#approving-plugins).
4. Templates route every recipe to the built-in `placeholder` generator and every test to the
   `placeholder` judge, so `orc build -y <dir>` and `orc test <dir>` run with no account. The
   outputs are stand-ins and the test verdicts check nothing. Say so; do not present either as
   real.
5. Local templates route images and video to the ComfyUI plugin instead, which generates on a
   ComfyUI server the user runs, by default on their own machine. Before building, check that
   ComfyUI answers (`curl -s http://127.0.0.1:8188/system_stats`) and that the user has the
   model files the template's `project.yaml` names. Building takes minutes and loads the GPU,
   so build only when the user asks. Tests still go to the `placeholder` judge.

## Approving plugins

`orc init` installs each plugin the project declares and asks to approve what it asks for: the
hosts it may call and the credentials it needs. `orc.lock` records the approval, and `orc`
enforces it on every call. The prompt needs a terminal, which an agent does not have.

1. Read `plugins` in `project.yaml` and tell the user which plugins `orc init` will install, from
   which source. The plugin's README says which hosts and credentials it asks for. Ask them to
   approve.
2. Only once they approve, run `orc init -y <dir>`, and show the user the hosts and credentials it
   printed for each plugin. Never pass `-y` on your own: it approves whatever a plugin asks for.
3. If a plugin asks for more than it was approved for, `orc init` asks again. Treat that as a new
   approval: tell the user what changed before running `-y` again.

## Editing rules

- Every document starts with `version: orc/v1`, `kind` and `name`, then its own fields, flat.
  Never nest under `metadata` or `spec`, and never put template syntax in YAML.
- Names are lowercase letters, digits, `_` and `-`, unique per kind across the directory.
- Reference other documents by typed address: `entity.yeti`, `copy.tagline`, `asset.key_art`,
  `feed.liveops.end_date`. Paths to files are relative to the file that holds them.
- `recipe` names a task such as `image.key_art` or `video.image_to_video`, never a model. Which
  plugin runs it is decided by `routes.generate` in `project.yaml`.
- A deliverable's matrix axes must be `target`, `locale`, or an axis declared under the
  project's `axes`. Add a new axis to the project before using it.
- Entities are identity (characters, products, places, the brand). Raw files a single asset
  consumes are a `Material`, not an entity.
- Every target a deliverable ships to needs a spec. `targets: { version: ... }` in `project.yaml`
  pins a release of `layerai/orc-targets`; for a target it lacks, add an `orc-targets/v1` file
  to the project. Never invent limits for a spec: take them from the destination's documentation.
- A deliverable's `text` maps the targets' text fields (`primary_text`, `headline`) to copy. A
  field ships only to the targets that have it, and needs a `locale` matrix axis.
- `Test` documents are `brand`, `policy`, or a free-text `assert`, scoped by a `selector` that
  matches labels or axis values. They are judged by the plugin `routes.judge` names.
- A `Feed` is an external JSON source, such as an event calendar. Builds read the snapshot pinned
  in `orc.lock`, never the live source. `on_change: pin` updates it only on `orc feed update`;
  `propose` reports a newer snapshot from `orc plan`; `follow` takes it. A deliverable's
  `expires_with: feed.liveops.end_date` makes `orc publish` take it down after that date.

## After every edit

Run `orc validate <dir>`; fix every error before going on. Then run `orc plan <dir>` and tell the
user what will be created, rebuilt or retired and why, using the reasons the plan prints. Building
can spend money once a real generator is routed: run `orc build` only when the user asks, and show
the plan first.

After a build, run `orc lint <dir>`: it checks copy against each target's text limits (a warning
shows where text is cut, an error where it is rejected) and the built files against the target's
media, size and aspect ratio. Fix errors and report warnings. `orc test <dir>` judges each test
case once and reuses the verdict from the state until the test, the output or the judge changes;
with a real judge it can spend money, so run it when the user asks.

`orc publish <dir>` ships every deliverable that is built, lint-clean and passing its tests, and
lists the rest with the reason each waits. With no publisher routed, it exports to `dist/` for
upload by hand. A publisher plugin ships to a live channel: run `orc publish` only when the user
asks, and show its plan first.

To show the user where the project stands, run `orc report <dir> -o <dir>/report.html` and give
them the file. It is one self-contained page: the graph with what is current or stale, the last
build, lint, tests, what `orc publish` would do, and previews of the built outputs. It only reads,
so run it whenever it helps. `--format csv` gives a row per node, and `--format json` the whole
model.
