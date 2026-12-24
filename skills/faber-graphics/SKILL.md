---
name: faber-graphics
description: Plans and creates specific, non-generic visual assets (SVGs, icons, illustrations, diagrams, and raster images) tailored to the user's exact request, with an asset implementation plan and strict anti-AI-slop design rules. Use when the user types /faber-graphics or asks to design or generate images, logos, icons, or visual assets.
---

<img src="./logo.svg" alt="faber-graphics logo" width="36" height="36" />

# Faber Graphics

Create **intentional, domain-specific visual assets**—never generic AI-slop graphics. Every asset must be planned first, tied directly to the user's real product or request, and cleanly executed.

## 1. Ask First (Specificity Before Generation)
If any visual requirement is unclear, ask the user in one concise message before planning:
1. **Asset purpose & placement**: Logo, icon set, hero illustration, Open Graph card, architecture diagram, or product visual?
2. **Exact subject & message**: What specific object, workflow, or concept should the viewer recognize immediately?
3. **Brand palette & style**: Hex colors (or light/dark surface), stroke/flat/editorial style, and any typography rules.
4. **Target dimensions & format**: Exact `width × height` / aspect ratio, and format (`SVG` for icons/logos/diagrams, `PNG`/`WebP` for rich raster scenes).

## 2. Create `graphics_plan.md` First (Wait for Approval)
Before generating or writing any image file:
1. Write a clear `graphics_plan.md` (see `references/AssetRules.md`) listing:
   - Each asset's exact output path, format, and dimensions/viewBox
   - The specific visual composition and subject (no vague descriptions)
   - Exact color tokens (max 2–3 brand accents + neutral ink/surface)
   - How it avoids generic AI clichés
2. Present `graphics_plan.md` to the user and **wait for their feedback or approval** before creating the assets.

## 3. Anti-AI-Slop Visual Rules (Mandatory)
- **Zero generic AI clichés**: Never generate glowing neon-purple/cyan brains, floating holographic cubes, plastic 3D blobs, generic stock handshakes, or busy rainbow gradients.
- **No garbled text**: Do not embed unreadable or hallucinated text inside generated raster images; render UI/labels in crisp HTML/CSS or clean SVG `<text>` only when needed.
- **Minimalist & consistent**:
  - Icons: Uniform `viewBox` (e.g. `48x48` or `24x24`), consistent stroke weight (`1.5px`–`2px`), rounded caps/joins, and clean integer/half-pixel coordinates.
  - Illustrations & Hero assets: Clear focal point, generous whitespace, and purposeful hierarchy.
- **Accessible & theme-safe**: Check contrast and legibility on both light and dark backgrounds where applicable, and provide meaningful `alt` text.

## 4. Verify Before Finishing
- Confirm every planned asset exists at its exact path and matches its planned dimensions/format.
- Inspect rendered SVGs/images for clipping, misaligned strokes, contrast issues, or unused `<defs>`.
- Report all created assets, dimensions, and any manual optimization or integration steps left.
