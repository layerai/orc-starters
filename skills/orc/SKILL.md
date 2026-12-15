---
name: orc
description: Install the orc CLI (ORC, the Open Runtime for Creatives) and start, edit, validate, plan and build an ORC creative project. Use when the user wants to set up orc, start a creative project from a template, add an entity, copy, asset, deliverable or variant axis, or understand why orc plans to rebuild something.
---

# Working with ORC projects

ORC describes a creative project as YAML documents in a directory. The `orc` CLI validates the
project, plans what changed since the last build, builds only that, and records the result in
`orc.lock`.

## Install

1. Check for Go: `go version`. ORC needs Go 1.27 or newer. If it is missing, tell the user and
   suggest their usual installer (`mise use go@1.27`, `brew install go`); do not install a
   toolchain without asking.
2. The repositories are private for now, so Go needs to know:
   `export GOPRIVATE=github.com/layerai/*`. Git must be able to read `github.com/layerai/orc`
   (`gh auth status` shows whether the user is signed in).
3. Install: `go install github.com/layerai/orc/cmd/orc@latest`.
4. Check: `orc --version`.

## Start a project

1. Copy a template from this repository's `templates/` into the user's chosen directory. Ask
   which template fits when it is not obvious:
   - `liveops-event-pack`: a mascot and a tagline cut into UA videos and store tiles.
2. Rename the project in `project.yaml` and replace the example entities, copy and references
   with the user's own.
3. Run `orc init <dir>`, then `orc validate <dir>` and `orc plan <dir>`.
4. Templates route every recipe to the built-in `placeholder` provider, so `orc build -y <dir>`
   runs with no account and makes stand-in outputs. Say so; do not present placeholders as real
   generations.

## Editing rules

- Every document starts with `version: orc/v1`, `kind` and `name`, then its own fields, flat.
  Never nest under `metadata` or `spec`, and never put template syntax in YAML.
- Names are lowercase letters, digits, `_` and `-`, unique per kind across the directory.
- Reference other documents by typed address: `entity.yeti`, `copy.tagline`, `asset.key_art`,
  `feed.liveops.end_date`. Paths to files are relative to the file that holds them.
- `recipe` names a task such as `image.key_art` or `video.image_to_video`, never a model. Which
  plugin runs it is decided by `routes.build` in `project.yaml`.
- A deliverable's matrix axes must be `target`, `locale`, or an axis declared under the
  project's `axes`. Add a new axis to the project before using it.
- Entities are identity (characters, products, places, the brand). Raw files a single asset
  consumes are a `Material`, not an entity.

## After every edit

Run `orc validate <dir>`; fix every error before going on. Then run `orc plan <dir>` and tell the
user what will be created, rebuilt or retired and why, using the reasons the plan prints. Building
can spend money once a real provider is routed: run `orc build` only when the user asks, and show
the plan first.
