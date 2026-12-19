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

## Skills

- A skill is a directory under `skills/<name>/` with a `SKILL.md` whose front matter has `name`
  and `description`.
- A skill must never tell an agent to spend money or publish without the user asking: building
  with a real generator and publishing both wait for an explicit request.
- Keep skills in step with the engine: a skill must never write YAML the current `orc` rejects.

## License

By contributing, you agree that your contributions are licensed under the [Apache License 2.0](LICENSE).
