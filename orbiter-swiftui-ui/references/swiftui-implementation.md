# SwiftUI Implementation Notes

## Porting Steps

1. Copy `assets/OrbiterDesignSystem.swift` into the app target.
2. Confirm the file is added to the Xcode target Sources membership.
3. Replace ad hoc colors, borders, and button styles with `OrbiterColor`, `OrbiterMetric`, `.orbiter(...)`, `.orbiterIcon(...)`, `.orbiterPanel(...)`, and `.orbiterInputChrome(...)`.
4. Build the app shell around one global sidebar and an app header.
5. Move filters into `OrbiterSegmentedTextControl`, `OrbiterSegmentedIconControl`, menus, or compact toolbar buttons.

## Shell Pattern

Use `assets/OrbiterShellTemplate.swift` when starting a new app. It gives:

- `OrbiterWorkspaceShell`: global sidebar + main content + optional inspector.
- `OrbiterAppHeader`: app/workspace title, subtitle, badges, and actions.
- `OrbiterHeaderTabBar`: compact top-level workspace tabs.

## State

- Prefer `@Observable` app models.
- In views, use `@Bindable` for shared app model bindings.
- Keep `@State` private and local to purely visual state.
- Put business logic in testable models/services, not view bodies.

## Form And Table Density

- Use 30 pt controls and 26 pt compact controls.
- Use 8-12 pt internal padding.
- Keep label columns stable.
- Show counts and readiness through badges, not large banners.

## Visual QA

Check:

- Text does not overlap or truncate important labels.
- Selection states do not change row height.
- Local filters are not implemented as extra sidebars.
- Inspector content is contextual and useful while editing.
- Light and dark mode retain contrast and hierarchy.
