---
name: orbiter-swiftui-ui
description: "Build or refactor macOS/iPadOS SwiftUI productivity apps into the Orbiter UI style: a quiet Linear-like design system with compact navigation, tokenized light/dark colors, hairline panels, SF Symbol controls, dense workflow surfaces, app-level headers, inspector panels, and polished admin-tool ergonomics. Use when the user asks to reuse the current Fact/Orbiter visual style, build Linear-like SwiftUI screens, create a native macOS management app, design dashboards/settings/workspaces/sidebars, or package these components for another SwiftUI project."
---

# Orbiter SwiftUI UI

## Purpose

Use this skill to create or refactor SwiftUI app surfaces in the Orbiter style: quiet, precise, compact, and workflow-first. The target feel is closer to Linear, Xcode, and a polished native admin tool than to a marketing page.

## Workflow

1. Inspect the existing SwiftUI app structure before changing UI.
2. Add or reuse `assets/OrbiterDesignSystem.swift` for tokens, buttons, badges, panels, sidebars, dividers, empty states, and segmented controls.
3. Choose the shell shape:
   - App-level navigation: one global sidebar.
   - App/workspace context: use a top app header, segmented control, toolbar, or tabs.
   - Detail assistance: use one right inspector only when it carries review, validation, or contextual help.
4. Build screens from dense sections and rows, not marketing cards.
5. Run build/test and inspect the screen visually when possible.

## Layout Rules

- Avoid five-column feeling. Do not stack local sidebars beside the global sidebar and version/app selector. Move locale filters, device filters, and mode switches into the app/global header or a content-top toolbar.
- Keep at most three persistent zones visible: global sidebar, main workspace, optional inspector.
- Use lists for navigation, panels for grouped controls, and rows for repeated data.
- Prefer compact section headers, badges, icon buttons, and segmented controls.
- Use cards only for repeated entities, modals, individual panels, and framed tools. Do not put page sections inside decorative cards.
- Keep radius at 5-8 pt for controls and panels unless the host app already uses another token.
- Use light gray canvas/sidebar, white or near-white panels, subtle borders, restrained accent color, and high text contrast.

## Component Rules

- Use SF Symbols inside icon buttons and labeled action buttons.
- Use icon-only buttons with `.help(...)` for toolbar commands.
- Use segmented controls for modes and filters, not rows of large pills.
- Use badges for counts, status, and mode labels.
- Use `foregroundStyle`, `clipShape(.rect(cornerRadius:))`, `@Observable`, and modern SwiftUI APIs.
- Keep controls stable in size; hover/selection states must not shift layout.
- Avoid decorative gradients, orbs, bokeh, oversized hero type, and one-note palettes.

## Resources

- Read `references/design-language.md` when choosing layout, density, palette, or component behavior.
- Read `references/swiftui-implementation.md` when implementing or porting components.
- Copy `assets/OrbiterDesignSystem.swift` into a SwiftUI target when the host app lacks Orbiter tokens.
- Use `assets/OrbiterShellTemplate.swift` as a starting point for apps that need a global sidebar plus app header/content/inspector layout.

## Validation

- Build with the host app's normal command (`xcodebuild`, `swift build`, or the existing package scripts).
- For new screens, verify at desktop and narrow widths that text fits, controls do not overlap, and the app does not feel like nested sidebars.
