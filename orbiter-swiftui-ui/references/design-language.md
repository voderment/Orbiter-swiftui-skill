# Orbiter Design Language

## Product Feel

Orbiter is a quiet native productivity UI for complex management tools. It should feel calm, exact, and operational: dense enough for daily use, polished enough to trust, and restrained enough that content stays primary.

## Visual Tokens

- Canvas: soft gray, not pure white.
- Sidebar: slightly cooler gray than canvas.
- Panel: white/light panel in light mode, raised graphite in dark mode.
- Border: hairline, visible but soft.
- Accent: restrained blue-violet; use for selection and primary status, not large backgrounds.
- Status: green for ready, amber for review, red for blocking/destructive.
- Radius: 5 pt for small controls, 7 pt for panels/buttons, 10 pt only for larger framed tools.

## Layout

- Prefer one global navigation sidebar.
- Put app-level context in a top header: app name, bundle ID, version, locale/device segmented controls, primary actions.
- Put workflow-local filters in the header or content toolbar, not a second or third sidebar.
- Put validation/readiness/help in a right inspector when it is valuable while editing.
- Keep content max widths purposeful: forms can be 720-920 pt; inspectors can be 320-420 pt.

## Surfaces

- Summary pages: compact title, section labels, rows, and small action buttons.
- Workspaces: header, metrics, toolbar, primary editor/list, optional inspector.
- Rows: icon, title, optional subtitle, trailing badge or count.
- Empty states: centered icon tile, concise title, one-line guidance.

## Interaction

- Use buttons instead of tap gestures.
- Add `.help(...)` to icon-only controls.
- Keep selected state obvious through soft fill + border, not saturated color.
- Keep action copy short: `Open Copy`, `Apply All`, `Export`, `Refresh`.

## Anti-Patterns

- Do not add nested sidebars for filters, locales, or device wells.
- Do not use large marketing hero layouts inside an app shell.
- Do not use gradient blobs, decorative orbs, large rounded pill stacks, or stock-style imagery.
- Do not make every section a floating card; panels should serve function.
