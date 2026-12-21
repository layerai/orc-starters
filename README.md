# ORC starters

Project templates for [ORC](https://github.com/layerai/orc), the Open Runtime
for Creatives.

> Status: early, tracking the `orc` engine as it changes.

## Templates

These templates build with no account and no GPU. Every recipe goes to the built-in `placeholder`
generator, which makes stand-in outputs:

| Template | What it makes |
| --- | --- |
| [`liveops-event-pack`](templates/liveops-event-pack) | A two-week in-game event: one mascot and one tagline, cut into 18 UA videos and 6 store tiles across three targets, three locales and two openings |
| [`marketing-asset-kit`](templates/marketing-asset-kit) | A mobile game's store presence and UA creative: seasonal icons, layered screenshots, app previews and custom product pages, and gameplay, UGC, static, mashup, hook-refresh and trend videos |

Route to a real generator plugin when you are ready to generate. Each release attaches every
template as `<name>.tar.gz`, its files at the archive's root:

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

### Local templates

These templates generate real images and video on your own machine, with the
[ComfyUI plugin](https://github.com/layerai/orc-plugin-comfy). Nothing leaves the machine, and
there is no account or API key:

| Template | What it makes | Models |
| --- | --- | --- |
| [`social-teaser`](templates/social-teaser) | The smallest: one key art animated into a 5-second clip, shipped to Reels and TikTok in three locales | Z-Image Turbo, Wan 2.2 TI2V 5B |
| [`character-sheet`](templates/character-sheet) | A character's references drawn into a portrait, a side view and two poses for review, and a store spotlight | Qwen-Image-Edit Lightning |
| [`app-store-screenshots`](templates/app-store-screenshots) | Two captioned screenshots from app captures, for iPhone 6.9-inch and Google Play phones in three locales. The model draws the art once with no text, and the [text plugin](https://github.com/layerai/orc-plugin-text) sets each locale's caption in real fonts, so it is spelled exactly as the copy | Qwen-Image-Edit Lightning |
| [`liveops-event-pack-local`](templates/liveops-event-pack-local) | `liveops-event-pack` with real generation: key art, a 9:16 hero clip, UA videos and store tiles. It has no voiceover, since the plugin makes no audio | Qwen-Image-Edit Lightning, Wan 2.2 TI2V 5B |

1. Install and start [ComfyUI](https://github.com/comfyanonymous/ComfyUI). It listens on
   `http://127.0.0.1:8188`.
2. Download the model files the template uses into ComfyUI's `models/` folders. The plugin's
   [README](https://github.com/layerai/orc-plugin-comfy#model-files) lists each file and its folder.
   The Qwen-Image-Edit templates use its 4-step Lightning build in place of the plugin's default
   diffusion model, about a minute an image on an Apple M-series Mac instead of about 17:
   `qwen_image_edit_2511_fp8_e4m3fn_scaled_lightning_comfyui_4steps_v1.0.safetensors` from
   [lightx2v/Qwen-Image-Edit-2511-Lightning](https://huggingface.co/lightx2v/Qwen-Image-Edit-2511-Lightning/tree/main),
   in `diffusion_models`. Its text encoder and VAE are the ones the plugin lists.
3. Unpack the template and build it. `orc init` installs the plugin and asks you to approve
   `127.0.0.1`, the only host it may call:

   ```sh
   mkdir -p ~/my-teaser
   curl -fsSL https://github.com/layerai/orc-starters/releases/latest/download/social-teaser.tar.gz | tar -xz -C ~/my-teaser
   orc init ~/my-teaser
   orc plan ~/my-teaser
   orc build -y ~/my-teaser
   orc report ~/my-teaser -o ~/my-teaser/report.html
   ```

Replace the stand-in references and captures with your own art before you judge the results.
Tests go to the `placeholder` judge, which passes every case without checking it.

## With a coding agent

Paste this into a coding agent that can run commands (Claude Code, Codex, Cursor):

```text
Set up ORC for me: read https://opencreativeruntime.com/agents.md and follow it.
```

It installs `orc` and starts a project from the latest release of these templates. The guide and
the [orc skill](https://github.com/layerai/orc/tree/main/skills/orc) agents use for ORC work live
in [layerai/orc](https://github.com/layerai/orc), next to the CLI they describe.

## Keeping templates valid

Every template must pass `orc validate` and `orc plan` with the current engine, and every
template without plugins must build, lint, test and publish too. CI runs this check; to run it
yourself before committing:

```sh
scripts/check-templates.sh
```

CI has no ComfyUI, so it does not build the local templates. Build one with ComfyUI running before
you change it.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md). Every commit needs a DCO sign-off (`git commit -s`), and
everyone follows the [Code of Conduct](CODE_OF_CONDUCT.md). Report security issues privately, as
[SECURITY.md](SECURITY.md) describes.

## License

[Apache License 2.0](LICENSE). Copyright 2026 Layer AI, Inc.
