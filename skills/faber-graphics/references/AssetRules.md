# Faber Graphics — Asset Rules & Plan Template

## Format Selection
| Asset Type | Format | Why |
| :--- | :--- | :--- |
| Logos, icons, badges, UI diagrams | **SVG** | Infinite sharpness, tiny size, themeable strokes/fills |
| Photos, rich scenes, complex textures | **WebP / PNG** | Natural lighting and detail without bloated SVG paths |
| Social / Open Graph previews | **PNG (`1200×630`)** | Universal crawler & social platform support |

## Anti-Slop Checklist
- [ ] Does the graphic depict the **exact** product/concept requested rather than a generic tech cliché?
- [ ] Is the palette limited to 2–3 intentional colors + neutral surface/ink?
- [ ] Are all SVG strokes, corner radii, and `viewBox` grids consistent across the set?
- [ ] Is there zero garbled or decorative fake text inside the image?
- [ ] Does it remain legible at its smallest intended display size (e.g., `24px`–`32px` for icons)?

## `graphics_plan.md` Template

```markdown
# Graphics Implementation Plan: <Project / Feature>

## 1. Visual Direction
- **Style**: <e.g., Minimalist geometric linework / Editorial flat illustration>
- **Palette**: Surface `#111113`, Border `#27272A`, Ink `#F4F4F5`, Accent `#F59E0B`
- **Anti-Slop Guardrails**: <What clichés are explicitly avoided>

## 2. Asset Inventory
| Asset | Path | Format & Size | Specific Subject & Composition |
| :--- | :--- | :--- | :--- |
| Brand Logo | `public/logo.svg` | SVG (`48×48`) | ... |
| Hero Visual | `public/images/hero.webp` | WebP (`1200×800`) | ... |

## 3. Approval
- Reply with any palette, subject, or dimension changes before asset generation begins.
```
