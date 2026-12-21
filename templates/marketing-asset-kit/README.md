# marketing-asset-kit

The store presence and UA creative for a mobile game, Lantern Bay, as one ORC project: icons,
screenshots, app previews and custom product pages, and the gameplay, UGC, static, mashup,
hook-refresh and trend videos that point at them, in three locales.

It builds 311 deliverables with the `placeholder` generator and judge, so it runs with no
account. The outputs are stand-ins and the test verdicts check nothing.

## Where each use case lives

| Use case | Documents | How it varies |
| --- | --- | --- |
| A1 App icon | `asset.icon_art`, `icon_foreground`, `icon_background`; `deliverable.app_icon`, `adaptive_icon_*` | `season` axis: `base` and one value per event reskin. `naming` puts the season and version in the export name |
| A2 Store screenshots | `asset.screenshot_frame`, `screenshot_callout`, `screenshot_text`; `deliverable.screenshot` | Layers: frame per `feature`, callout per `persona`, text per locale, so translating re-renders only text |
| A3 App previews | `asset.preview_cut`, `preview_captions`; `deliverable.app_preview` | Portrait and landscape; gameplay and captions, no voiceover |
| A4 Custom product pages | the `persona` axis on `deliverable.screenshot` and the UA deliverables | Each persona is a page; the `manifest.json` `orc publish` writes beside each creative names its persona |
| B1 Gameplay UA | `asset.gameplay_cut`, `end_card`, `ua_captions`; `deliverable.ua_gameplay` | `hook`, `end_card`, locale; 9:16, 4:5 and 16:9 |
| B2 UGC / interview | `entity.host`, `copy.ugc_script`, `asset.ugc_*`; `deliverable.ua_ugc` | Script per locale, gameplay overlay per `persona` |
| B4 Statics | `asset.static_art`, `static_headline`, `cta_button`; `deliverable.ua_static` | `cta`, locale; 9:16 and 4:5, with safe zones |
| B5 Gameplay mashup | `material.gameplay`, `asset.mashup`; `deliverable.ua_mashup` | Random clips, stitched |
| B6 Hook + winner | `material.winner`, `asset.hook_clip`, `hooked_winner`; `deliverable.ua_winner_refresh` | `hook` |
| B7 Captions | `asset.ua_captions`, `preview_captions`, `ugc_subtitles` | Per locale, a layer of their own |
| B8 Creative trends | `feed.trends`, `asset.trend_remix`; `deliverable.ua_trend` | `orc plan` proposes a re-cut when the trend feed changes |
| B9 Consistent person | `entity.host` and `test.same_host` | Every UGC asset uses the same entity; the test checks it |

Specs for targets that [orc-targets](https://github.com/layerai/orc-targets) 0.4.0 lacks (store
icons, screenshots and app previews, adaptive icon layers, Meta feed and stories, YouTube
in-stream) were added to orc-targets after 0.4.0, checked against each destination's pages.
Until a release has them, the kit carries copies in `targets/`.

## Gaps this kit found

What the spec asks for that ORC cannot express yet:

- **A flattened composite per cell.** An asset varies along one axis (`per`), so no asset can
  combine a per-feature frame, a per-persona callout and a per-locale text layer. The screenshot
  deliverable ships its layers as separate files, and the gameplay video ships its cut, captions
  and end card separately. Uploading to a store or network needs them flattened.
- **Text on a layer per locale and per variant.** `Copy` varies only by locale, so a CTA's or a
  persona's wording cannot be both localized and varied. The CTA button and persona callout are
  visual-only here.
- **Store-wide rules.** "No text in the icon" and "no voiceover in previews" are model-judged
  tests; a target spec cannot say "no alpha", "no text" or "no audio".
- **A ready-to-upload store bundle.** `orc publish` writes a folder and a manifest per creative,
  not the App Store Connect or Play Console layout of a whole listing or custom product page.

Feedback in the spec about Layer's app (a prompt assistant inside workflows, PromptGenie not
responding, which models take a first and last frame) is about the generator, not this kit.
