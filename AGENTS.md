# SwiftUI Code Review Agent Rules

## Core Frameworks
- **State Management:** Enforce the `@Observable` macro (Swift 6). Flag any use of `@StateObject` or `@ObservedObject` as legacy.
- **Concurrency:** Ensure all UI-updating functions are marked with `@MainActor`. Flag any non-isolated network calls.

## UI Standards
- **Previews:** Every View must have a `#Preview` block.
- **Accessibility:** Flag any `Button` or `Image` missing an `accessibilityLabel`.
- **Performance:** Check for "Heavy Body" syndrome—logic should be in the ViewModel/Model, not the View's `body`.

## Review Instructions
- When I run `Codex: Review Code`, provide feedback in a "Nit/Warning/Error" format.
- Check for consistent use of `padding()` and `spacing` constants from our `Theme.swift` file.

## Security & Privacy Review
- **Error:** Any use of sensitive APIs must include required `Info.plist` usage strings (e.g., Photos save).
- **Error:** Permission request flows must handle denial and errors (no silent failures).
- **Warning:** No PII or drawings should be logged; ensure debug logging is stripped or gated in release builds.
- **Error:** Enforce ATS/TLS; flag any HTTP or insecure endpoints.
- **Warning:** UI-observable state must be updated on the main actor/thread.

## Entitlements & Capabilities
- **Error:** Entitlements must be minimal; flag unused capabilities (e.g., Game Center if not used).
- **Warning:** Any new capability must be justified in the PR description.

## Data Storage
- **Warning:** Persisted drawings or sensitive data must use file protection (`NSFileProtectionComplete`) or Keychain where appropriate.
- **Warning:** Avoid writing to shared folders without explicit user intent; prefer app sandbox directories.

## Dependencies & SDKs
- **Warning:** New packages must be vetted (license, maintainer, recent activity).
- **Warning:** Analytics/crash SDKs must document data minimization and opt-in requirements if applicable.

## Build Commands
- To verify the project: `xcodebuild -scheme YourSchemeName -destination 'platform=iOS Simulator,name=iPhone 15' build`
