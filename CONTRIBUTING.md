# Contributing to ORC starters

This repository follows the [ORC contributing guide](https://github.com/layerai/orc/blob/main/CONTRIBUTING.md):
the same Code of Conduct, pull request process and [DCO](https://developercertificate.org/) sign-off
(`git commit -s`). What is specific here:

## Templates

- A template is a complete project under `templates/<name>/` that passes `orc validate` and
  `orc plan` with the current engine.
- Route every recipe to the built-in `placeholder` generator, so the template builds with no
  account. Show how to switch to a real generator in a comment in `project.yaml`.
- A local template is the exception: it routes to the ComfyUI plugin, so it generates on the
  user's own machine with no account. It names the models it runs in `project.yaml`, routes only
  recipes the plugin makes, and has real PNG or JPEG references, since ComfyUI cannot load
  anything else. CI only validates and plans it, so build it against ComfyUI before you open the
  pull request.
- Keep reference files tiny stand-ins; never commit real brand assets you do not own.
- Add the template to its table in the README.

## Releases

Each release attaches every template as `<name>.tar.gz`, and orc's agents.md unpacks the latest
one with the latest `orc` release. CI checks every template with both `orc` main and that
release; a template that needs an unreleased engine waits for the engine's release.

The orc skill for coding agents moved to [layerai/orc](https://github.com/layerai/orc/tree/main/skills/orc).

## License

By contributing, you agree that your contributions are licensed under the [Apache License 2.0](LICENSE).
