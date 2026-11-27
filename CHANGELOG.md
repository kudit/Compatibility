# Changelog

## v1.21.10 2026-11-26
Added deprecated-API regression tests with compiler-gated deprecation-warning suppression so we can keep deprecated compatibility declarations available in Debug builds.
Merge version-history strings across local writes and incoming cloud updates, and allow Application's initial cloud sync ten seconds before saving its merged history.  Fixed the issue where testing would reset the version history strings which was the real issue.
Use the stack-backed LegacyList and explicit LegacyListRow wrappers in Compatibility diagnostics and test screens to ensure line goes across in short fields.
Add plural-ending support for any Collection, based on its element count.
Show immediate module information while additional details load, and documented that detailed information should include the immediate fields.
Clear the UTM guest CoreSimulator cache after connecting and before checking available build space.
Print the Compatibility code version used by spichecks at startup, reading it from Package.swift or installer metadata instead of duplicating the version in the runner.
Hide expected deprecation warnings from SPI diagnostics while keeping other compiler warnings visible.

## v1.21.9 2026-11-17
Preserve successful SPI matrix cells across package edits for failure-focused reruns; clear cached passes after the selected matrix succeeds or with --reset.
Limit the older-compiler UTM matrix to macOS, iOS, and watchOS; tvOS and visionOS remain covered by the current host compiler.

## v1.21.8 2026-11-17
Cache successful SPI matrix cells per package and resume after a failed check; add --reset to rerun the selected matrix.
Exercise Pasteboard decoding/read selection and SafeArea legacy layout and preference paths in the shared test catalog.

## v1.21.7 2026-11-16
Changed cloud and special property field display as secondary color instead of gray for better contrast with rainbow background.
Added SafeArea inset construction and Pasteboard representation coverage to the shared test catalog and Swift Testing suite.
Forward shared test assertion failures to Swift Testing at their original source locations while preserving the in-app and older-platform runner.
Updated the SPI checker for XROS SDK/compiler matching, current UTM bundle discovery, and temporary SwiftPM module caching.
Accounted for package source size in the UTM disk check, made scratch reserve configurable, and reclaimed each platform's build scratch immediately.
Added Xcode release references to the compatibility timeline.
Pulled up macOS version names from Device.
Filter compiler availability-floor and known cross-SDK toolchain diagnostics from SPI output while retaining package errors and actionable warnings.

## v1.21.6 2026-11-09
Set SPI_BUILD for WASI and Android checker builds, while leaving Linux enabled to validate packages' Linux-only products.

## v1.21.5 2026-11-09
Set SPI_BUILD for local Static Linux SDK checks so the Glibc-only terminal demo is excluded like it is in Swift Package Index builds.

## v1.21.4 2026-11-09
Added a reusable Swift Package Index compatibility check command (designed for my personal environment but could be adapted to be more generic with a configuration if someone else wants to use it - it's purely optional so tracked here to help pre-check to have more confidence that SPI checks will pass since they often take days now).
Fixed SPI errors for older devices with older build targets.
Added additional `accessibilityHidden` and `help` modifier fallbacks for older SwiftUI targets.
Made more tests run in parallel.
Guard SwiftUI-only test registration and make the unused Glibc import optional for Static Linux SDKs.
Avoid duplicate OperatingSystemVersion conformances already supplied by Android Foundation.
Backport safe-area inset edge types so the API remains available before macOS 12, and preserve leading/trailing safe-area support for foldable layouts.
Gate Scene helpers at their native introduction versions.
Use existing Backport view modifiers in legacy list, disclosure, and menu layouts so their minimum deployment targets remain buildable.
Reduce Backport test scrolling to one motion with a conditional correction, and skip an unnecessary final toggle reset.
Add a dependent-package wrapper that runs the SPI checker matching the resolved Compatibility version.
Guard iCloud test registration and navigation fallbacks at their watchOS availability floors.

## v1.21.3 2026-10-27
Added Angle type available before/without SwiftUI.
Added instructions and fixes for Xcode 27.
Replaced the Compatibility screen's native List with a reusable LegacyList and reused Backport.Section for its section content.
Drove EnvironmentView icon geometry and row sizing from the same interpolated animation progress to avoid the initial position jump.
Added Angle conversion/ordering/Codable tests and Backport.DisclosureGroup fallback binding tests.
Avoided multi-child ViewBuilder tuples in availability fallbacks and modernized legacy watchOS progress and menu paths.
Expanded deterministic Network coverage for URL-string GET and POST requests, entitlement errors, response decoding, and download failures.
Removed unnecessary deprecated `foregroundStyle`.
Added `build all` shorthand.

## v1.21.2 2026-10-19
Fixed incorrect availability gate in networking code.

## v1.21.1 2026-10-19
Fixed versions that weren't in sync in last upload.

## v1.21.0 2026-10-19
Standardized @avaiable checks so that they are only on SwiftUI code and set the minimums to iOS 13, macOS 10.15, tvOS 13, watchOS 6 to improve availability constraints to be more backwards compatible.
Added a `Backport.HierarchicalShapeStyle` name and native style conversion, content-masked gradient rendering on legacy systems.
Split Backport.swift into multiple files when there is a top level structure.
Backported ClearableTextField to the package's minimum SwiftUI deployment targets, keeping FocusState and submit handling on newer systems.
Kept ClearableTextField's clear-button accessibility label compatible with macOS 10.15.
Added `Backport.ProgressView()` with a native SwiftUI indicator where available and an animated fallback for the package's minimum deployment targets.
Added hierarchical and gradient foreground-style backports with shared opacity values for fixed Color framework colors.
Added a documented `Backport.Link` with native and legacy platform URL-opening paths.
Added `StringLikeProtocol` for reusable SwiftUI labels, clarified AsyncImage's `SwiftUI.Image` type references, and added an SF Symbol view fallback for macOS 10.15.
Made AllTestsListView available on iOS 13 using state-owned observable storage and a private observing subview; consolidated Link, GroupBox, and navigation-title rendering with `StringLikeProtocol`, removed the redundant concrete-image initializer, and kept gradient styling beside the other Backport view modifiers.
Isolated SF Symbol fallback maps to `@MainActor` so that they can be editable, added runtime `available()`/`safe` resolution for system and bundle assets, and retained only `Backport.Section` title initializers that adapt the OS availability difference.
Added `Backport.task(priority:_:)` with inherited actor context, and a legacy modifier isolated to SwiftUI's supported OS minimums with view-lifetime task cancellation.
Added an optional `AttributedStringText(markdown:)` text view that renders Markdown and links where native attributed text is available and returns `nil` on older systems.
Added `Backport.Menu` with native menus where supported and a scrollable navigation fallback on older systems and watchOS.
Added `Backport.toolbar(content:)` with unchanged native `ToolbarContent` forwarding, plus a view-based overlaid action bar for older systems and tvOS. Added ShapeStyle-based background and masked foreground fallbacks for gradients, including conic gradients.
Shared one legacy progress indicator between `Backport.ProgressView` and `Backport.AsyncImage` so their legacy loading appearances match on modern preview platforms.
Use UIKit and AppKit native activity indicators for the legacy spinner fallback to match each platform's current system appearance.
Added Backport test cases for gradient styling, presentation/product styles, navigation, and view factories identified as unvisited in coverage reports.
Added a focused Swift Testing adapter for the new Backport coverage cases so they can be run without invoking network-dependent tests.
Made the macOS navigation stack size fallback safe when no AppKit application window exists, allowing headless view construction.
Added deterministic coverage for network tests, toolbar/link/task native and legacy paths, and SF Symbol fallback resolution.
Confirmed shared coverage for Backport animation, Glass conversion, presentation and layout modifiers, labeled/group boxes, navigation and file presentation, TabView fallback, and both onChange closure forms; UI coverage toggles scrolling to exercise the change handlers.
Used focusable Button activation for legacy tvOS menu opening, including tvOS 13 where SwiftUI tap and long-press gestures are unavailable.
Added a `Backport.Menu` `onOpen` callback that runs before legacy navigation and from native menu-label activation.
Used `navigationDestination(isPresented:)` for the visionOS legacy menu route to avoid the deprecated `NavigationLink(isActive:)` initializer.
Excluded watchOS from the UIKit progress indicator branch so its legacy spinner uses the SwiftUI fallback.
Use UIKit symbol and asset lookup on Mac Catalyst, where the AppKit image initializers are unavailable.
Added deterministic URLSession tests for native and legacy request/download paths, transport errors, and invalid HTTP responses.
Exercised String, Substring, and LocalizedStringKey text conversion and Link initializers, and covered all hierarchical opacity tiers.
Covered legacy AsyncImage's loading and loaded rendering states, plus task cancellation and replacement behavior.
Added CloudStorage wrapper coverage for primitive, optional, raw-value, date, binding, and backing-store paths.
Added bundle metadata fallback tests using a temporary bundle fixture.
Improved Code Coverage to 88%.

## v1.20.1 2026-10-14
Updated CONTRIBUTING.md guidance.
Added the PHPFrog Plickle server-field encoding check to the fetchURL GET and POST tests.
Removed Tuple warnings in os 27 with Backports.  Unfortunately requires littering AnyView erasures so hopefully doesn't cause a performance hit on older devices.
Added a cross-platform `textInputAutocapitalization` backport and focused Backport API coverage.
Tests coverage up to 87%!

## v1.20.0 2026-09-16
Added MixedTypeField initializers to make defining dictionaries easier.
Added additional UI tests to improve code coverage (increased to 87%).

## v1.19.10 2026-09-12
Deprecated `Pasteboard.system.copyToPasteboard(_:)` and `Pasteboard.system.readFromPasteboard()` since the `copy(_:)` and `read()` forms make more sense and those were unnecessary and only added in Compatibility v1.16.
Expanded naked `safeShell()` to include context.
Updated and cleaned up `CONTRIBUTING.md` instructions.
Removed the UIKit fallback and unnecessary main-actor isolation from build environment queries, with a shared synchronous-call regression test.
Documented the pre-26.1 visionOS detection limitation and caller-side workarounds.
Added older-OS fallbacks for JSON pretty printing, ordinal formatting, Unicode emoji properties, temporary-directory tests, and throwing shell launches on Intel macOS.
Lowered the library iOS deployment declaration to iOS 8 while retaining the Swift tools and Swift Playgrounds requirements.
Added portable `BackportOutputFormatting` options with native delegation, lossless recursive key sorting, slash escaping, and synchronous legacy-target regression checks.
Added Foundation-present legacy routing and native/fallback comparison checks; reject unknown JSON formatting option bits instead of silently dropping them.

## v1.19.9 2026-08-31
Added the main-actor-isolated `Module.testEntries()` convenience, recursively flattening each module's reusable tests and dependencies in dependency-first order without mutating registration state.

## v1.19.8 2026-08-28
Added an array-based `ModuleTestEntry.entries(including:)` overload so packages with dynamically discovered module graphs can reuse Compatibility's test adapter without maintaining duplicate entry types.
Added automatic `ModuleTestEntry.entries()` discovery for registered module graphs so submodule test targets can share the Compatibility testing adapter without repeating module lists.

## v1.19.7 2026-08-28
Expanded `Backport.GroupBox` title overloads to accept any `StringProtocol`, while routing localized keys through the same string-based implementation.

## v1.19.6 2026-08-27
Fixed tvOS bug introduced by agent in the last patch.

## v1.19.5 2026-08-27
Made `AllTestsListModel` lazily resolve the registered module list when tests start, ensuring app-registered modules appear while preserving specific-module-first ordering.
Made every reusable test row rerunnable by tapping anywhere on the row, while retaining the dedicated play button.

## v1.19.4 2026-08-27
Fixed WASM threading issue.

## v1.19.3 2026-08-25
Prepared platform-build fixes for Swift Package Index: guarded SwiftUI-only test registrations, excluded unavailable visionOS glass APIs, and isolated Dispatch-dependent scheduling from WASM targets.
Hardened URL parsing so malformed request strings fail before URLSession can misreport them as entitlement errors.
Learned that legacy tab bar reordering is too difficult to re-implement in SwiftUI.  Removed the `.enableCustomization()` modifier that never worked correctly.

## v1.19.2 2026-08-25
Added `.backport.tabViewStyle(.sidebarAdaptable)` support and implemented platform fallbacks with `@ViewBuilder` branches, without `AnyView` erasure.
Updated the Compatibility demo to use the backport style API directly.
Addressed additional function availability support for tvOS and watchOS.
Added foreground-style and Label backports for older SwiftUI targets, extended the change-observer fallback to iOS 13/tvOS 13, and guarded glass, CloudStorageSync, EnvironmentsView, and Dispatch-dependent paths for unsupported platforms.
Added descriptive SF Symbol icons to the Compatibility demo's tab items.
Added native iOS 18 tab customization with a pre-iOS 18 UIKit `UITabBarController` customization fallback.
Moved tab customization into reusable `.enableCustomization()` view modifier support for any `TabView`.
Removed `AStack`'s `AnyView` storage, added a `Backport.GroupBox` fallback for older SwiftUI targets, and lowered adaptive showcase availability to tvOS 13/watchOS 6.

## v1.19.1 2026-08-25
Updated `RadialTestView` to list every registered module with its current version, including modules registered through consuming packages.
Retained the `ClosureTestView` compatibility typealias for modules that use the earlier name.

## v1.19.0 2026-08-24
Expanded reusable mixed-type coding coverage for keyed and unkeyed containers, numeric decoding, and deterministic failure paths.
Made the Material demo navigation trigger an unambiguous accessibility Button and strengthened its UI-test lookup.
Retained reusable Debug and Threading coverage with process-global debug state restoration via `defer`.
Added `Compatibility Testing Library` and `ModuleTestEntry` so reusable module `TestCase`s run as named parameterized Swift Testing cases in SwiftPM and Xcode.
Unified reusable test execution through one lifecycle with parallel/serialized modes, source-aware failures, and reliable cleanup of mutable debug settings.
Consolidated debug formatting and source-context handling, and removed unnecessary main-actor isolation from debug logging.
Corrected `main` so it can be called from any thread while only its closure is main-actor isolated; full-runtime WebAssembly now uses real Swift concurrency for main-actor scheduling.
Removed misleading WASM/Embedded fallbacks for `sleep`, `background`, and `delay`; these APIs are now unavailable there rather than silently providing incorrect semantics. `main` remains available on full-runtime WASM but is unavailable in Embedded Swift.
Improved the reusable test UI and Xcode/SwiftPM test integration, including parameterized Test Navigator results and unified unit/UI test execution.
Expanded contributor guidance for short, staged, maintainer-reviewed coding workflows.
Updated `closure` and `if` view modifiers to take `@ViewBuilder` so that contents don't need to be wrapped in `Group {}`.
Fixed several functions that were unnecessarily gated to macOS 12 but supported on macOS 10.15.
Changed `buildDate` to return an optional rather than forcing today's date when `buildDate` cannot be determined. 
Added and re-worked visual tests into showcase views.
Moved `SourceContext` out of tests and into `Debug.swift` since it is now used in multiple non-test code.
Created typealias of `String` to `SFSymbol` to make call sites and APIs clearer without changing contracts.
Increased automated code coverage to 86%.

## v1.18.2 2026-07-23
Fixed Swift Package Index build errors and warnings across SwiftUI and WebAssembly targets.
Replaced conditional SwiftUI `Group` wrappers with direct `@ViewBuilder` results and concrete text-selection types.
Audited WebAssembly gates to maximize full-runtime WASI code reuse while retaining focused fallbacks for architecture and Embedded Swift limitations.
Corrected main-actor isolation, shared-test registration, networking capabilities, version ownership, and WASI debug calls.

## v1.18.1 2026-07-23
Restored the concise synchronous `main {}` and `background {}` functions as nondeprecated, pre-concurrency-compatible APIs while retaining qualified `Compatibility` and iOS 13+ `Task` alternatives for ambiguous call sites.
Documented SwiftUI's current whole-value text-selection behavior on iOS-family platforms without adding a UIKit-backed range-selection workaround.
Updated the shared main-thread test to protect the concise `main {}` spelling and its main-thread behavior.

## v1.18.0 2026-07-22
Simplified the test UI to use the ordered, deduplicated modules already registered with `Build`, while preserving the focused single-module view and reversing only the all-modules presentation order.
Started the complete shared test catalog eagerly and non-blockingly, and made failure details selectable through an availability-compatible text-selection backport.
Strengthened Swift 6 concurrency safety by main-actor isolating mutable module registration and shared tests on all supported platforms, including WASM and WASI, and enabled detached `TestCase` execution on current WebAssembly runtimes.
Replaced obsolete platform-wide exclusions with focused capability checks, enabling supported SwiftUI, Codable, pasteboard, actor-isolation, and test code on full-runtime WebAssembly while retaining fallbacks for genuinely unavailable threading, timer, reflection, and Embedded Swift features.
Standardized WebAssembly `Version` coding and round-trip coverage, relied directly on Linux Foundation's existing conformances, and corrected cross-platform build issues involving debug lookup and Apple-only networking error values.
Updated the demo, README, and contributor guidance for the registered-module test UI, conditional-compilation audits, Embedded Swift distinctions, version synchronization, and post-change validation.

## v1.17.1 2026-07-21
Added compiler-assisted migration fix-its to deprecated collection and pasteboard APIs whose replacements preserve the original call semantics.
Corrected existing deprecation rename spellings so dictionary and threading compatibility wrappers point to their complete replacement declarations.
Kept behavioral migrations message-only when creating an observer, changing comparison behavior, converting receiver types, or supplying additional debug-format arguments cannot be expressed safely by Swift's `renamed` attribute.
Updated legacy DataStore comments to reference `Task.main` and match the current threading API.

## v1.17.0 2026-07-21
Added an ordered, empty-by-default `Module.tests` catalog and a public module test UI that identifies the source module and version.
Introduced `TestCase`, lifecycle hooks, reusable expectation helpers, and one shared `Compatibility.tests` catalog for live apps, previews, and Swift Testing.
Moved reusable tests beside the code they exercise, collected them in the shared catalog, and kept integration-only tests in the Development test target.
Added `Task.main`, `Task.background`, `Task.sleep`, and `Task.delay` conveniences while preserving the existing `Compatibility` threading APIs and deprecated unqualified wrappers.
Added `SourceContext` for carrying call-site information through asynchronous helpers.
Improved portability across Apple platforms, Linux, WASM, WASI, and Embedded Swift, including Linux networking, full-runtime WASM Codable support, explicit unavailable-sleep warnings, and corrected availability checks.
Improved test reliability and speed by running independent tests concurrently, tightening timing checks, and isolating tests from user files, pasteboards, persistent storage, and optional live services.
Changed forgiving `Version` parsing so nonnumeric runs separate components instead of merging unrelated digits.  NOTE: This is technically a breaking change but should be better.  If you need the original parsing behavior, please consider using a custom parser.  This shouldn't change anything already in major.minor.patch format.

## v1.16.0 2026-07-17
Added `Module` protocol as a template for all Modules including lazy asynchronous GitHub license discovery.
Added dependency-aware module registration through `Build.allModules`, `Build.register`, and `Module.include()`, with automatic Compatibility registration and optional top-level module registration from `Application.track(including:)`.
Included every registered module's asynchronously loaded fields and version in application support descriptions so this can be injected by adding additional modules.
Made URL file-system tests portable by creating and cleaning up a unique directory inside the platform-provided temporary directory instead of assuming macOS `/Users/Shared` exists.
Separated Build code into separate file for clarity.
Made additional Application values nonisolated so they can be accessed in alternative contexts and audited all methods for isolation needs.
Added `Field` struct for information used in description in a way that can be structured for other uses/display.
Documented the new structured `Field` APIs and added focused formatting, conformance, initialization, and coding tests.
Created `FieldView` and moved `TestCheck` to that file and out of Compatibility.swift.
Re-worked CompatibilityEnvironmentTestView to use newly created data-driven functions.
Added human-readable `description` output to `MixedTypeField`, including list-style array descriptions intended for displays and email.
Added `Sendable` and `Hashable` conformance to `MixedTypeField`.
Added generic `Collection.ends(with:)` support with standard suffix edge-case coverage.
Renamed `FileManager.files(in:)` to the more accurate `entries(in:)`, retained a deprecated source-compatible forwarding method, and added a deterministic temporary-directory test to the shared test suite.
Moved numeric convenience, integer helper, Version, and date-parsing coverage from Swift Testing-only functions into the shared in-app named test collections.
Restored the original iCloud ubiquitous key-value store value after its integration test completes.
Added `TESTING` launch environment convention for flagging test UI environments.
Added an XCTest-only `.backport.tap()` that uses remote Select on tvOS, and marked the launched demo app as testing during UI tests.
Preserved and restored complete UIKit and AppKit pasteboard contents around the Compatibility copy test.
Made asynchronous timing tests tolerate normal scheduling delays on loaded UI-test and CI hosts without accepting early completion.
Corrected outdated README requirements and examples, and documented module metadata, shared tests, UI-test detection, and license loading.
Deprecated Compatibility.copyToPasteboard().
Added platform-neutral `Pasteboard` and `PasteboardItem` APIs with UIKit, AppKit, and process-local fallbacks, dedicated tests, complete-content restoration, and a deprecated Compatibility forwarding API.
Added and documented the dynamic Application.forceUnknownAppIdentifierForTesting override.
Lowered the Swift package's declared macOS baseline to SwiftPM's minimum macOS 10.10 while retaining availability boundaries for newer APIs.
Updated module documentation for Apple and WebAssembly concurrency behavior and recorded that contributor rules and the App Store Styleguide now live in `CONTRIBUTING.md`.

## v1.15.2 2026-07-13
Made `Build.isDesignedForiPad` compile with older Apple SDKs by dynamically querying the iOS 26.1 `ProcessInfo.isiOSAppOnVision` property only after its runtime availability check.
Removed unnecessary --package-path properties from swift build and test examples.

## v1.15.1 2026-07-12
Synchronized the package manifest, public Compatibility version constant, and Xcode app marketing version after the `v1.15.0` changelog release was committed with stale `1.14.5` version values.
Added `isApp`, `isCommandLineTool`, and `isRunningTests` to Build flags.
Documented the three runtime flags, added matching `Build.Environment` cases and symbols, and prevented tests or extension bundles from being misclassified as command-line tools.
Excluded the Xcode test plan from the SwiftPM test target, logged active Build environments and symbol names during Bundle Tests, and serialized the legacy Named Tests bridge to prevent shared-state and timing interference.
Replaced the probabilistic shuffled-order assertion with a deterministic element-preservation check.
Added a documented Unicode emoji for every Build environment and used those portable representations in command-line environment reports when emoji output is enabled.
Repaired the shared CompatibilityTests Xcode scheme and explicitly attached the checked-in test plan so Xcode displays the test suite instead of an empty autocreated plan.
Added back code coverage calculations.

## v1.15.0 2026-07-12
Updated the README to include information about the library name in case agents make the incorrect assumption about the naming.
Added an opt-in `compatibilityCLI` executable target with `banana` and `parseDate` demonstration commands, plus SwiftPM tests that are omitted from Swift Playgrounds manifests to enable tests in Swift Package Index.

## v1.14.5 2026-07-06
Expanded the public README styleguide draft for contributor and AI-agent workflows, including changelog structure, prompt logging, Compatibility dependency expectations, and App Store README outline guidance.
Added `Application.isFirstRunOnDevice` using local-only version tracking so apps can distinguish a first launch on this device from a first launch across iCloud-synced history.
Added `Array.rotated(_:)` for cycling array values such as color palettes.
Added in-framework coding round-trip tests for JSON, dictionary, and `MixedTypeField` Codable helpers.
Added a `CompatibilityUITests` smoke test bundle that launches the demo app and checks the first visible SwiftUI content path so UI code contributes to coverage.
Verified the Mac Catalyst Metal toolchain search-path warning is caused by Xcode selecting a supplemental MobileAsset toolchain; forcing the default Xcode toolchain silences the missing `swift/maccatalyst` path.

## v1.14.4 2026-07-01
Added README prompt context for Xcode/Codex changelog handling, version bump rules, code comments, and Swift logging/documentation preferences.

## v1.14.3 2026-07-01
Added Sendable conformance to `Build.Environment`.

## v1.14.2 2026-06-30
Removed matched geometry from `EnvironmentsView` after SwiftUI continued reporting duplicate inserted sources in list rows, keeping the expand/collapse behavior with simpler scale and label transitions instead.
Added the SF Symbols version table comment from Device into `Symbols.swift` for clarity when choosing symbol availability.

## v1.14.1 2026-06-29
Made `Build.Environment.test` public so package clients can check each environment case directly.

## v1.14.0 2026-06-28
Moved generic Symbol code from Device into Compatibility, including shared `SymbolRepresentable` support for environment metadata.
Added a minor-version release boundary for the manual environment display work, including the new `EnvironmentsView` and Compatibility demo integration.
Restored explicit `Package.swift` visionOS platform support by moving the manifest to Swift tools 5.9, which keeps Swift Package Index and visionOS package clients aware of the supported platform.
Tightened the new `EnvironmentsView` compiler guards to match the rest of the SwiftUI preview/demo files for Swift Playgrounds compatibility.
Implemented `Build.isDesignedForiPad` for visionOS iPad-compatible launches by checking UIKit's interface idiom in addition to macOS iOS-app detection.
Added explicit `.horizontal`, `.vertical`, and `.adaptive` orientation support to `AdaptiveLayout` and `AStack`, then used vertical layout for expanded `EnvironmentsView` rows.
Matched expanded environment text colors to their icon colors so disabled entries render gray while enabled entries keep their environment tint.
Fixed Swift Playgrounds parsing of the `Build.isDesignedForiPad` platform check by avoiding negated `os(...)` conditions in `Application.swift`.
Made the whole Compatibility environment list row toggle the shared `EnvironmentsView` expansion state.
Left-aligned `EnvironmentsView` rows, kept icon movement animated, slid labels in from the icon side, and increased icon/text size while expanded.
Removed the external `EnvironmentsView` expansion binding because the view fills its row for touch handling while still centering compact icons.
Aligned expanded environment labels by giving every symbol a fixed-width icon column, so wider icons no longer push their text to the right.
Reworked compact and expanded `EnvironmentsView` bodies to animate state changes explicitly with `withAnimation`.
Updated `EnvironmentsView` to use matched geometry for icons so they move and scale between the centered compact row and expanded vertical list, while labels slide out from the icon column.
Converted historical changelog entries to the heading-style `## vX.X.X YYYY-MM-DD` format with release text on following lines.

## v1.13.10 2026-05-09
Updated `RadialLayout` and `RadialStack` so wrapped last items are masked by the first items at the radial seam, preserving the intended visual stacking when items overlap.  Made the Xcode project's local `Compatibility Library` package product reference explicit so package resolution survives clean rebuilds. ** Passes all Swift Package Index Checks! **

## v1.13.9 2026-05-08
Fixed documentation typo with `debugLevelsToIncludeTimestamp`.  Annotated safeShell to make it clear that the errors are expected on other platforms. Added Backport.TabView for watchOS 6. ** Passes all Swift Package Index Checks! **

## v1.13.8 2026-04-17
Simplified the tvOS behavior of `Backport.TabView` so it now uses the normal non-page `SwiftUI.TabView` presentation instead of the navigation-list fallback.  Removed the now-unneeded reflected tab item parsing helpers.  This keeps the backport API stable while relying on the built-in tvOS tab behavior again.  Removed the experimental `Backport.TabView` wrapper entirely now that the existing `TabView` plus `.backport.tabViewStyle(.page)` behavior is sufficient.  `CompatibilityDemoView` and related previews now use plain `TabView` again, relying on the page-style backport to no-op on tvOS instead of introducing a separate tab container API.

## v1.13.7 2026-04-17
Added a `Backport.Image(systemName:)` helper that works across platforms without relying on result-builder limited-availability handling, allowing older macOS builds to fall back cleanly when SF Symbols-backed `Image(systemName:)` is unavailable.  Updated the low-availability radial preview usage to rely on that helper.

## v1.13.6 2026-04-17
Relaxed the public availability of the new `RadialLayout` backport and `RadialStack` back down to the earlier supported SwiftUI platforms: iOS 13, macOS 10.15, tvOS 13, and watchOS 6.  This keeps the new variadic radial fallback usable on older OS versions while preserving the native `Layout` implementation on iOS 16+ and corresponding newer platform releases.

## v1.13.5 2026-04-17
Added a backport of `RadialLayout` so existing `RadialLayout { ... }` usage now works on platforms that predate SwiftUI `Layout`.  The container now uses the native layout implementation on iOS 16+ and a variadic-view radial positioning fallback on earlier supported SwiftUI platforms.  `RadialStack` now delegates directly to the same implementation for consistent behavior.  Refactored the new tab container API from `BackportTabView` to `Backport.TabView` so it matches the rest of the backport naming style while keeping the same tvOS navigation-list fallback behavior.  Fixed a regression where the non-tvOS path recursively called `Backport.TabView` instead of `SwiftUI.TabView`, which caused a runtime crash during view construction.  Fixed bad date test.

## v1.13.4 2026-04-16
Fixed the open Bugs to fix list items that were practical in the current codebase.  Reworked the test UI so `AllTestsListView` keeps stable test instances instead of recreating them during view updates, and `Test.run()` now avoids overlapping runs and doesn't require the test object to survive background completion updates.  Replaced the tvOS page-based demo navigation with a navigation list so content remains focusable after moving between demo screens, and added a tvOS `Menu` fallback that behaves like a navigable menu list instead of relying on the broken native tvOS menu behavior.  Added `BackportTabView`, which preserves normal `TabView { ... }.tabItem { ... }` syntax on supported platforms while automatically falling back to a navigation-list presentation on tvOS by reflecting the stored tab item label views.  Reverted `CompatibilityDemoView` back to a single shared tab declaration so the demo syntax is stable across platforms, while tvOS still gets accessible navigation.  Fixed the `Date.pretty` test expectation so it checks the platform-specific localized joiner between date and time.

## v1.13.3 2026-04-15
Bumped patch version and updated 2026 copyright notices.  Added shared `Date.supportedParseFormats` documentation/implementation cleanup and tests for supported date parsing formats.  Clarified README requirements and added a date parsing example.  Removed the completed roadmap item for adding a failable supported-format date initializer since `Date(parse:)` now covers and documents that behavior explicitly.

## v1.13.2 2026-04-14
Fixed Installation Issue #1.

## v1.13.1 2026-04-12
Fixed documentation warnings (Swift 6.2 on macOS).

## v1.13.0 2026-04-08
Fixed typo with last changelog date.  Added simpleTitleCase() function that just makes the first letter of each word capitalized.  Don't affect other characters (if you want that, you can lowercase() and then titleCase()).

## v1.12.0 2025-10-13
Refactored build flags into a `Build` struct so that we can use in legacy versions that don't support `ObservableObject` required by `Application` (which also allows us to simplify configurations since these values no longer require Foundation).  Added `floor()` function when not available (like in WASM).  Added `widgetAccentable()` backport.  Added Build.Environment enum to facilitate iteration of build properties. ** Passes all Swift Package Index Checks! **

## v1.11.32 2025-10-08
Old Linux support for Swift 5.10. **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.11.31 2025-10-08
Added stub mock conformance of Version to Codable on WASM.

## v1.11.30 2025-10-07
Additional WASM conditional checks.

## v1.11.29 2025-10-06
Added precision backport for Double in WASM.  Added backports for `replacingOccurrences(of:[String])` for WASM.  Migrated `CharacterSet` additions and backport to separate file. **Supports all platforms EXCEPT WASM but passes all other Swift Package Index Checks!**

## v1.11.28 2025-10-06
Added Codable protocol for WASM so that we don't have to conditionally conform in WASM. **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.11.27 2025-10-05
Missed a conditional check around the date requirement of `DateStringRepresentation` since this isn't present in WASM. **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.11.26 2025-10-05
Added back `DateString` as a type so that we can use in WASM as a type (but without working date features).

## v1.11.25 2025-10-05
Added `CaseNameConvertible` stub for WASM so that it can be used but until we have a backport, there will not be a way to get this to work on WASM.

## v1.11.24 2025-10-04
Fixing errors with macOS availability checks.

## v1.11.23 2025-10-04
Fixing errors with version dependencies.

## v1.11.22 2025-10-04
Removed import for `.rainbow` to prevent circular dependencies and simply have a private implementation of `.rainbow`. ** BROKEN **

## v1.11.21 2025-10-04
Tried to re-work color inclusion in `ClosureTestView` so that import of Color will properly overwrite when compiling.  Impossible due to cyclic inclusions? ** BROKEN **

## v1.11.20 2025-10-03
Added additional WASM fix in Test.

## v1.11.19 2025-10-02
Added `main {}` backport for WASM so we don't have to adjust code.  Attempted to address `any Error` embedded swift error by removing `expect()` func from WASM. **Supports all platforms EXCEPT WASM but passes all other Swift Package Index Checks!**

## v1.11.18 2025-10-01
Additional WASM exclusions.  Added additional test functionality for symbols in ClosureTest. **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.11.17 2025-09-30
Additional WASM exclusions.  Added alternate implementation of `debug()` to avoid dynamic casting to `Any`. **Supports all platforms EXCEPT WASM but passes all other Swift Package Index Checks!**

## v1.11.16 2025-09-29
Additional WASM exclusions to enable clean compile on WASM.  Not sure why Foundation check is passing on WASM.  **Supports all platforms EXCEPT WASM on Swift 6.2 beta but passes all other Swift Package Index Checks!**

## v1.11.15 2025-09-28
Additional WASM fixes.  Added Double(String) backport when Foundation isn't available.  **Supports all platforms EXCEPT WASM but passes all other Swift Package Index Checks!**

## v1.11.14 2025-09-28
Added additional WASM gates. (os(WASM) OR os(WASI)) => (os(macOS) OR os(iOS)) for testing.

## v1.11.13 2025-09-27
Fixed weird fallback code but only in test so just removed.  Added additional WASM gates around codable.  **Supports all platforms EXCEPT WASM but passes all other Swift Package Index Checks!**

## v1.11.12 2025-09-26
Fixed AppIconWatch being included in Watch App.  Fixed issue with MixedTypeField Int not being able to be converted to Double.

## v1.11.11 2025-09-26
Additional Android/WASM fixes.  Added #if canImport(Android) and os(WASI) (in addition to WASM).

## v1.11.10 2025-09-25
Fixed tvOS issues.  Removed `@MainActor` from WASM builds by adding !os(WASM) (os(WASMX#) -> !os(WASM#))

## v1.11.9 2025-09-24
Added import for Color to the RadialLayout preview so that included packages won't warn.  Change MixedTypeFieldDictionary to default to an unordered dictionary so JSON encoding matches and cleaned up and simplified and optimized code.  This will mean that the output is inconsistent but that’s what the `sortedKeys` option is for.  Added Backport for `controlSize`.  Re-worked all the `swiftUIValue` conversions to be consistent.  Re-worked `firstKey` extension to work on any DictionaryConvertible so that it works on ordered dictionaries as well. **Fails tvOS**

## v1.11.8 2025-09-23
Fixed issue on visionOS (Glass is not supported there). **Supports all platforms EXCEPT WASM in 6.2 beta but passes all other Swift Package Index Checks!**

## v1.11.7 2025-09-22
Re-worked `AStack` so that we can get the orientation chosen in the body block should we need to add different layouts in different orientations. Did require type-erasure via AnyView unfortunately.  If you know of a better way to do this, let me know.  Also fixed warning about Watch icon by separating into a separate icon set.

## v1.11.6 2025-09-20
Made trimmed functions on StringProtocol rather than String to make easier when splitting strings.  Changed `appendUnique` and `containsAny` and `containsAll` to require `Equatable` rather than `Comparable`. **Supports all platforms EXCEPT WASM in 6.2 beta but passes all other Swift Package Index Checks!**

## v1.11.5 2025-09-18
Fixed issue with certain Application functions accidentally not being public anymore.  **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.11.4 2025-09-18
Added some fixes for test cases to bring code coverage to 87% without Foundation, 58% with.

## v1.11.3 2025-09-18
Added some additional backports for when Foundation is missing.  Changed Application from requiring Foundation and Combine to having different definitions when Foundation is available allowing most of the compiler checks to be valid even without Foundation or Combine.  Added back Testing framework when Foundation is missing, just excluding tests that require Foundation.  Improved DoubleConvertible to piggy back on BinaryInteger and BinaryFloatingPoint for larger compatibility.  Added MixedTypeField bridge for Foundation-less JSON encoding and decoding.  **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.11.2 2025-09-15
Fixed some broken code when Foundation is missing.  Added backport of `components(separatedBy:)` in that case.  Removed test using `localizedDescription` when Foundation is missing.  Removed `retroactive` from Swift < 6.0.  Added lots of tests but somehow code coverage was reduced to 49%.

## v1.11.1 2025-09-14
Fixed issue with default value string optional being too generic and conflicting with default String implementation.

## v1.11.0 2025-09-14
Removed more functions and added fallback for when Foundation is not available (like WASM).  Fixed `.glassEffect()` backport.  Made default value string optional more generic to account for Character? or Numeric?.  Added `prettyJSON` output convenience var.   Added compact version of Version.  Upgraded PropertyIterable to allow for fetching KeyPaths and now when fetching properites, they are an OrderedDictionary rather than an unordered one.  Added `MixedTypeField` for decoding mixed type JSON arrays.  Added tests to bring test coverage to 57%.

## v1.10.18 2025-08-25
Apparently forgot to actually add `glassEffect()` backport in v1.10.16. Also added `statusBarHidden()` backport since unavailable in tvOS, etc.  Enabled `backgroundMaterial()` in iOS 13 and adjusted fallback behavior.  Added iOS 26 icon (doesn't work?).  Added `compilerVersion` since this reports differently from `swiftVersion` apparently.

## v1.10.17 2025-08-13
Fixed issues with WASM and Watch OS errors.  Added Backport.Material for bridging when Material is not available.  Added check for Foundation support where needed.  Threading and several other bits of functionality now require Foundation to use.  Several other pieces can still be used without Foundation. Added tests to bring test coverage to 56%.   ** ALL SWIFTPACKAGEINDEX TESTS PASSED! **

## v1.10.16 2025-08-11
Added `presentationBackground()` to the demo.  Added `AdaptiveLayout` and `AStack` (test in material sheet). (Failed watchOS and WASM with Swift 6.2 beta)

## v1.10.15 2025-06-11
Addressed Thread Sendable and Dispatch issues by adding a fallback for WASM and Android.  **Supports all platforms including WASM and Android and passes all Swift Package Index Checks!**

## v1.10.14 2025-06-11
Removed circular dependency on Color and reverted to extension.  Color version should be used externally when included since Compatibility rainbow extension is not public.

## v1.10.13 2025-06-11
Added Color import when available for RadialLayout preview (so builds when included with Color framework.)

## v1.10.12 2025-06-11
Fixed issue where [Color] not available on non-Apple platforms.  Added missing Thread in WASM and Android by backporting stubs.

## v1.10.11 2025-06-10
Extracted `.rainbow` included for previews to use the Color version when available.  Improved RadialLayout preview.  Added public initializer for RadialLayout so can be used outside project.  Removed warnings running in Swift Playgrounds for Application tests.  Note: When building, Swift Playgrounds 4.6.4 currently has a bug where it has trouble choosing the root application target rather than included module app targets which causes issues for #Previews.  Removed requirement of Darwin.C when not Linux and can't import Darwin (was the cause of WASM and Android compile failures).  Removed odd instances of availability checking for tvOS 20 (which now that we have tvOS 26, that passes).  Added Collection conformance to OrderedSet.  Added tests to bring test coverage to 47%. (Failed Linux, WASM, Android)

## v1.10.10 2025-06-06
Added public visibility of Visibility backport.  Added `persistentSystemOverlays` backport.  Added tests to bring test coverage to 46%.  Updated Version string parsing.  Added a failable initializer for parsing strings.  Updated the implementation of the `string:defaultValue:` initializer.  Fixed so version character stripping isn't just trimming.

## v1.10.9 2025-05-14
re-worked compiler directives to fix issues with Linux visibility.

## v1.10.8 2025-05-14
Pulled `swfitVersion` to `Application` from `Device.CurrentDevice` so we can show what version the Playground is running.  Find a way to expose swift Playgrounds version.)  Added tests and added `debugSuppress` closure.  Added `debugLog` function for changing how messages are output.  Test coverage increased to 45%.  Updated conditionalized Playground code in Package (starting in 4.6, `#if SwiftPlaygrounds` is available).  Now does seem to work in Swift Playgrounds 4.6.4 again!

## v1.10.7 2025-05-04
Fixed bug with Linux SPI Test missing isURL in asURL function.  Fixed some bugs with differences in Linux code.  Tests came in handy here.  Added better backport for `backportPath`. *PASSES ALL SWIFTPACKAGEINDEX TESTS (including Swift 5.8 - 6.1!)*

## v1.10.6 2025-05-04
Added Int.string to quickly do String(value) so that it can be output without commas.  Added `containsAll` to String and Collections.

## v1.10.5 2025-05-04
Fixing bug with Linux SPI Test.  Added `Date.yesterday` and `Date().previousDay`.  Added `Double().isInteger` test.  Added additional tests bringing code coverage to 42%.  Noted that adding OrderedDictionaries does not seem to work... *FAILS LINUX SPI TEST*

## v1.10.4 2025-05-04
Updated so that levels that include timestamps can be customized.  Added debug tests.  Fixed so setting the default debug level AFTER being set actually changes the value.  Changed so `DebugLevel.currentLevel` and `.defaultLevel` reference the settings and aren't set at init so they can be changed by tests.  Need to ensure this doesn't violate any concurrency issues... Additional tests added bringing code coverage to 35%.  Added `.backport.scrollViewDisabled()`.  Added Pasteboard manipulation.  Fixed bug in `trimming([String])` where it was only trimmed once rather than repeatedly for all terms until finished. *FAILS LINUX SPI TEST*

## v1.10.3 2025-04-28
Fixed typo with date of 1.10.2. Moved where the breakpoint check happens in `debug()` so that it happens AFTER printing the error to the console for easier debugging. Added documentation for `caseName`.  Added additional Int tests.  Only flag if packages fail tests from now on.  Otherwise, assume all swift package index tests pass (removing *PASSES ALL SWIFTPACKAGEINDEX TESTS (including Swift 5.8 - 6.1!)* from below to clean up changelog).  Still fails in Swift Playgrounds 4.6.4  (FB17377610) but should work in 4.6.0—3.

## v1.10.2 2025-04-26
Added `String.collapse()`.  Added `allCharacters` and `asString` to `CharacterSet`.  Added `String.lines`.  Added `String.whitespaceStripped`.  Added additional tests.

## v1.10.1 2025-04-25
Added `Sendable` conformance to `DateString` and `DateTimeString`.

## v1.10.0 2025-04-25
Added `DateTimeString` and `DateString` types (structs with underlying String backing) for clearer storage of Date strings.  Moved all date formatting code to `DateString.swift` so formatting can be used on `Date` or `DateString` or `DateTimeString`.  Changed `numericDateFormat` to `numericDateTimeFormat` for consistency and clarity.  NOTE: This is a breaking change but if you're using `Date.numericDateTime` this won't change.  Improved tests so that failing tests will fail testing.  Added several additional test coverage.

## v1.9.9 2025-04-24
Added @discardableResult wrapper to debug wrapper.  Tested old package format for swift playgrounds (still needs to be different now).  Renamed `MySQLDateString` to `MySQLDateTimeString`.  Added `Date.mysqlDate` (separate from `mysqlDateTime`).  Added additional Date tests for code coverage.

## v1.9.8 2025-04-20
Fixed issues with running in Swift Playgrounds (Testing code was being included and we needed to condition out).  Consolidated duplicate `#if` statements in Package.swift for clarity.

## v1.9.7 2025-04-17
Fixed visibility issue with tests being inaccessible in conditional compilation.  Moved tests outside availability checks.

## v1.9.6 2025-04-17
Fixed issues where @CloudStorage was unavailable due to conditional removal.

## v1.9.5 2025-04-17
Added Swift Testing so we can check code coverage.  Removed all deprecated functions from testing by adding `#if !DEBUG`.  Moved `namedTests` to `Tests` rather than UI.

## v1.9.4 2025-04-16
Fixed build issues for Linux under Swift 5.8.  Added explicit `return`s since assumed returns and simplified syntax isn't available until Swift 5.9.  `CloudStorage` now requires Swift 5.9.

## v1.9.3 2025-04-16
Reordered keywords for `nonisolated(unsafe)` and added conditional compilation to hopefully prevent errors in Swift 5.9.  Attempted to better handle compiler checks for Swift 5.8 to maintain compatibility.  Now requires Swift 5.9 for anything that might have an @available check (so most UI code).

## v1.9.2 2025-04-16
Updated year in copyright and forced so copyright stays current.  Fixed Swift Playground asset warnings (Xcode as playgrounds still has duplicate build warnings).  This was helpful: https://sarunw.com/posts/how-to-fix-duplicate-references-warning/

## v1.9.1 2025-04-15
Fix concurrency errors and Linux errors.

## v1.9.0 2025-04-14
Crafted entire settings override framework for package configuration settings. Created method for customizing Compatibility settings (and other package settings) using SwiftSettings flag.  Added instructions to the README.  Changed CustomErrors to be structs instead of enums so we can include contextual information for custom handling.  Added ability to add timestamp to `debug()` calls for scripts.

## v1.8.1 2025-03-28
Fixed so `safeShell()` is on `Compatibility` and is public.

## v1.8.0 2025-03-28
Added `backportPath` on URLs and added encoding tests.  Added `isDirectory` to URLs.  Added `safeShell()` method of shell execution (only available in macOS).

## v1.7.1 2025-03-24
Added `bottomBackport` test and fixed so works on macOS.  Re-worked `tomorrow` to use new `nextDay` and `firstMoment` functions.

## v1.7.0 2025-03-12
Changed so `normalized` returns a non-optional.  This is technically a breaking change (hence the minor version increment) but hopefully usage is minimal (plus the fix is easy by simply removing any forced unwraps or checks).  Added backport `navigationDestination` and `textSelection`.  Moved Triangle Showcase up so can test on Apple TV (seems to cut tabs after this).  Fixed crashing issue with iOS 15 and `BackportNavigationStack`/`.navigationWrapper()` code. (Renamed NavigationStack to BackportNavigationStack to prevent unintented naming conflicts.)

## v1.6.8 2025-03-10
Fixed since `.focusable` is not available in iOS < 17.  Fixed missing package version update in v1.6.7.  Found a fix for packages and Swift Playgrounds v4.6+ (the iOSApplication name needs to be DIFFERENT whereas previous versions required it to be the SAME).

## v1.6.7 2025-03-10
Shifted around `Version.zero` to non-constrained extension to make more sense.  Added `resetVersionsRun()` for testing.  Fixed internal scoping of String versions run keys just in case we need to use outside the framework.  Added `tomorrow` and `tomorrowMidnight` date values.  Added test section for output formats.  Improved `Backport.LabeledContent` for compatibility with older devices (but now requires iOS 15 to use).  Removed pageViewStyle from TabViews on tvOS since it doesn't really work.

## v1.6.6 2025-02-28
Fixed internal `Version.zero` (doh!).

## v1.6.5 2025-02-28
Cleaned up redundant code for `Date.pretty()`.  Works fine under Swift Playgrounds 4.5.1 but not under Swift Playgrounds 4.6.2 (and 4.6?).  Added `Version.zero`.

## v1.6.4 2025-01-17
Added debugging output when replacing the identifier in preview/playground environment to fix issue with Score identifier being com.kudit.Score-.  Added check to prevent preview output alerting that iCloud doesn't work from spamming the logs.  Added in app name and identifier to compatibility info.  Fixed unnecessary check for iOS warning in Backport.

## v1.6.3 2025-01-15
Added some documentation to `asJSON()` function.  Fixed internal definition of Triangle initializer.

## v1.6.2 2025-01-14
Fixed double encoding of ampersands in `htmlEncoded` strings due to random access nature of dictionaries.  Added test.  Added double quote `"` to `&quot;` encoding.

## v1.6.1 2025-01-14
Fixed build limited availablility issue with watchOS.

## v1.6.0 2025-01-14
Added `pluralEnding()`.  Added `.backport.onTapGesture {}`.

## v1.5.4 2024-12-06
Added Backport.LabeledContent().  Added Date support to @CloudStorage.

## v1.5.3 2024-11-29
Attempted additional fixes to support Swift 5.8.  Assumed returns are made explicit.  Apparently neither `swift(` or `compiler(` work in linux with swift 5.8 for SPI, so giving up again.

## v1.5.2 2024-11-28
#Preview isn't the issue, it's literally the @available checks we need to filter out.  `swift(` doesn't seem to work so trying replacing them all with `compiler(`.

## v1.5.1 2024-11-26
Added `#if swift(>=5.9)` checks around `#Preview` macros which aren't supported in Swift 5.8.  If this doesn't work, try replacing `#if swift(` with `#if compiler(`.

## v1.5.0 2024-11-26
Removed duplicate `delay` code to fix errors with Swift 6.  Does mean that some code may not work and will need to be adjusted (if you need `delay { @MainActor in`, simply do `delay { main {` instead).

## v1.4.11 2024-11-26
Fixed so `scrollContentBackground` works on iOS 15.  Added a test to demonstrate.

## v1.4.10 2024-11-26
Addressing additional conversion issues that might be issues with Swift 6 for Swift Playgrounds iPad.  Added some additional `@MainActor` annotations for compatibility in Swift Playgrounds iPad.

## v1.4.9 2024-11-25
Addressing Swift 6 errors with using sync from non-isolated context.  Reduced requirement to Swift 5.8 to see if we can now pass additional Swift Package Index tests.

## v1.4.8 2024-11-22
Added `.fraction` option for backport `presentationDetents` and added test in `MaterialTestView`.  Also fixed missing version update in Compatibility.swift.

## v1.4.7 2024-11-21
Fixed issue with watchOS failing due to lack of `compact` product style.

## v1.4.6 2024-11-20
Restored package version to Swift 5.9 since 5.8 doesn't seem to work in SPI.  Added documentation to fill(strokeWidth:) function to be clear this is the Compatibility version.  Added synchronization button for DataStore test UI.  Added additional backports.  Added UIRequiresFullScreen key to info to silence warning when building iPad versions.

## v1.4.5 2024-11-05
Changed package version to Swift 5.8 to see if this will work to get all checks in Swift Package Index (does not).  Restored URL comparison but deprecated for transition assistance.

## v1.4.4 2024-11-04
Removed circular dependancy on Color.

## v1.4.3 2024-11-04
Added import of Color when available in Radial Layout previews.

## v1.4.2 2024-11-04
Added OverlappingStack and RadialLayout.

## v1.4.1 2024-11-04
Added compiler check for Threading `background` tasks so that warnings are silenced in Swift 6 but still works in Swift Playgrounds.  Removed URL comparison since causes warnings in Swift 6 and doesn't seem used most places (and where used, can simply reference the path comparison that it wraps).  Fixed issues with watchOS.  Fixed compile issues with Linux by removing `iCloudToken` variable.  Addressed @retroactive warnings in a way that works with Swift Playgrounds.  Added Embossed modifier.

## v1.4.0 2024-11-04
Fixed some preview issues with legacy deprecated compatibility code.  Added `scrollContentBackground` backport.  Added `safeAreaPadding` backport.  Added `disableSmartQuotes` view modifier.  Can simulate @CloudStorage acting like UserDefaults by setting `Application.iCloudSupported = false`.  Removed cloud monitoring notifications when using UserDefaults.  Added `.precision(significantFigures)` output for Doubles.

## v1.3.16 2024-10-23
Updated Compatibility version key to include SF Symbol versions.  Added `debugVersion` string to `Application` so can add debug flag if compiled for debug and don't have to use version.rawValue to use in string interpolation.  Added `numericFormat` as another `Date` format and `numericDateTime` as a quick value.  Added `buildNumber` and `buildDate` features to `Bundle`.  Extracted `Bundle` extension to it's own file.

## v1.3.15 2024-10-13
Attempting to fix Linux issue by refactoring HTML entities to use a loop rather than a long concatenation.

## v1.3.14 2024-10-13
Attempting to fix Linux issue.  Possibly related to warnings since Swift 6?  We can't address those until Swift Playgrounds updates for Swift 6.  Tried a conditional compile but Xcode still sees as Swift 5.10 (but maybe this will fix enough for Linux?).

## v1.3.13 2024-10-13
Fixed so HTML entities doesn't encode ASCII characters and orders ampersand encoding first so we don't end up with duplicate encodings of encodings.

## v1.3.12 2024-10-12
Added HTML entities conversion.

## v1.3.11 2024-10-09
Fixed missing availability check on `fetchURL`.

## v1.3.10 2024-10-09
Improved error checking to report missing entitlements for network connectivity.  Added `Data` return version of `fetchURL` that works similarly with the same error checking that is used under the hood by `fetchURL`.  Added ability to easily log an error at the throwing site rather than having to debug at the catching site.  Changed errors from having a description to having a localizedDescription to better conform to the error protocol.  Should still work for output.

## v1.3.9 2024-10-09
Fixed so builds run from Playgrounds app returns the proper identifier for Kudit Connect.  Also noticed that the version number previously was not updated anywhere!

## v1.3.8 2024-10-07
Fixed issue with Placard initializer being internal.  Has several issues with Swift 6 that can't be fixed until Swift Playgrounds is updated as the fixes are errors in Swift Playgrounds.  Added example Settings for macOS.

## v1.3.7 2024-08-16
Added automatic mapping for `@CloudStorage` where value is a `RawRepresentable` type that is a Double.  Added instructions for automatic mapping to custom types.

## v1.3.6 2024-08-14
Specified `.description` for issues with Swift 5.9 not being able to interpolate.  Added more fault-tolerance to `Version` parsing by trimming any non-numeric characters.  Added pretty output of `[Version]` for display.  Changed `Application` to a `@MainActor class` and removed `CustomStringConvertible` conformance since realistically, we'll want the same instance not a copy.  Hopefully this will address the last of the data race and Swift 5.9 errors.

## v1.3.5 2024-08-13
Tweaked threading code to hopefully fix all data race errors.

## v1.3.4 2024-08-13
Fixed watchOS app testing (needed to add/remove keys in Info.plist and update Entitlements to be hard-coded not dynamic).  Added test for when iCloud not available to use `UserDefaults` store.  Changed `iCloudSupported` test to assume supported on devices since this works even when logged out.  Simplified initialization of `CloudStorageSync`.  Improved appearance and behavior of `ClearableTextField` for better experience on Apple Watch (wasn't working at all before).

## v1.3.3 2024-08-13
Fixed issue for Linux and data race error.

## v1.3.2 2024-08-13
Fixed bug with sendable closure for `delay` by adding @MainActor versions.

## v1.3.1 2024-08-12
Addressed some data race errors and Linux compatibility issues.

## v1.3.0 2024-08-12
Fixed Environment checks not being public.  Fixed so `ClearableTextField` will gain focus when pressing clear button (but now requires iOS 15).  Fixed so `CloudStorageSync` works in Playgrounds.  Added `Application` for Monetization.  Moved environment checks back to `Application` now that it's included.  Moved CloudStorageSync var to static func so it doesn't pollute the global namespace.  Reduced version requirement for propertywrapper so Application doesn't have to be completely marked and can fallback to UserDefaults for older OS versions.  Added backport compatibility for `@Published` (may not actually work for updating views however).

## v1.2.7 2024-08-11
Fixed a couple more data-race safety errors.  Made test closures sendable.

## v1.2.6 2024-08-11
Addressing data-race error and Linux compatibility.  Added additional check for 2017 platforms to gate against linux but allow code in older iOS.

## v1.2.5 2024-08-10
Tweaked [Version] RawRepresentable to be more universal and not Compatibility specific.  Improved checks so that @CloudStorage can be used in older versions of watchOS, it just will use UserDefaults instead.  Restored DataStore for fallback compatibility.  Updated README with examples.  Fixed runtime publishing data-race errors.

## v1.2.4 2024-08-10
Attempting to fix linux support.

## v1.2.3 2024-08-09
Fixed several data race safety issues.  Fixed linux support.

## v1.2.2 2024-08-08
Standardized Package.swift, CHANGELOG.md, README.md, and LICENSE.txt files.  Standardized deployment targets.  Added DataStore code and added tests.  Added Date.nowBackport for supporting earlier versions.  Moved Environmental checks from Device so we can use in more places and needed for testing DataStores in previews.  Added `asDictionary()` method for Codable objects similar to `asJSON()`.  Standardized ordering and labelling of all `available` checks to iOS, macOS, tvOS, watchOS, visionOS (the order in which each platform got swift language support).  Also removed unnecessary `.0` from versions and unnecessary `macCatalyst` checks.  Fixed `Version` so that when encoded it stores as a `String` instead of as a struct.  Changed `Compatibility` to enum since it isn't really a structure and avoids accidentally instantiating.  Updated `ClearableTextField` to only update value when the field looses focus instead of every character (also fixed issue where that was not public).

## v1.2.1 2024-07-27
Moved fetchURL code into a Compatibility extension so can specifically target.  Doh!  Debug was printing at the right time I think, they were just set to .SILENT!  Fix for data race error.  Added additional sendable conformances on enums and made FileManager extension public.  Changed documentation for delay to be clear it runs on the same thread and doesn't force to main or background.

## v1.2.0 2024-07-25
Added additional onChange 2 parameter compatibility version and added ability to specify initial setting (and added documentation to match the new (current) implementations).  Moved threading functions into static Compatibility functions so that we can reference in case we're in a class that shadows the same function name (like running background {} from within a view that is trying to create a view).  Added returning background { } calls for cases where we need to await the results of the long-running background task.  Re-worked debugLevel features of debug statements so we aren't switching threads with the print statement to ensure debug statements output immediately and don't get printed out of order.  Added Compatibility.isDebug flag for testing if we've built for release or debug.  Added additional Backport code including `scrollClipDisabled()`.  Added set additions for OrderedSet and OrderedDictionary and added merging/interoperability between OrderedDictionary and Dictionary.

## v1.1.0 2024-07-19
Added withoutZeros function to Double.  Added .backport.navigationTitle() function for older iOS.  Fixed JSON coding issue (since we're using codable, don't need to verify that all the contents are actually JSON supported NSObjects).  Added additional version tests.  Added injection tests with a count to include expected failure and run count.  Fixed so debug breakpoints are accessible from the proper thread instead of being stranded on the main thread.  Added Placard shape.  Added Triangle shaped.  Fixed .backport.background(color)

## v1.0.18 2024-07-17
Added license usage example.  Added ability to pass in additional tests to the AllTestsListView(["Section Name": tests, "Section Name 2": tests2]).  Added fix for OperatingSystemVersion in swift Playgrounds (needed to do typalias wrapper trick).  Needed to make Linux hack of ObservableObject have public send() function to prevent complaints about internal acccess.  Added OrderedDictionary and OrderedSet based on swift-collections code but simplified (originally tried adding swift-collections as a dependency but it doesn't support watchOS 4).

## v1.0.17 2024-07-15
Fixed build failures for watchOS and Linux due to ByteView SwiftUI non-conditional inclusion.  Updated icon for new themeing.  Fixed wrong default count style in public ByteView initializer.

## v1.0.16 2024-07-14
Added public intializer for BytesView.

## v1.0.15 2024-07-14
Added check for macOS 12 in Development app.  Improved demo app.  Added BytesView.  Added improved test views.

## v1.0.14 2024-07-12
Removed unnecessary utf8data extension since Data(String.utf8) works as a non-optional.  Added Codable conformance for Version.  Updated/enhanced Version tests.  Added JSON encoding/decoding simple functions and removed unnecessary similar code.  Removed unnecessary Foundation imports.  Made changes to get Linux support validation (passes all SwiftPackageIndex tests for all platforms and safe from data races!).

## v1.0.13 2024-07-11
Undid structure form of HTML and PostData since it won't code/decode properly automatically in KuditFrameworks.  Seeing if typealias will work again (it does if we wrap the typealias in a structure).  Added an HTML test for attributedString.  Removed redundant old attributedStringFromHTML code.

## v1.0.12 2024-07-11
Needed to make HTML sendable.

## v1.0.11 2024-07-11
Not sure why the tvOS didn't warn about async function availability (probably because of app target), but warning in Color so fixing here.  Fixed so runs in Swift Playgrounds (missed testing this and there were some issues with global typealiases so converted PostData and HTML to structs).  Restored Network code by checking for combine OR FoundationNetowrking for Linux.  Added network requirement so tests pass in Swift Playgrounds.  Added networking tests to All Tests.

## v1.0.10 2024-07-11
Fixed missed watchOS check for version availability.

## v1.0.9 2024-07-11
Added support for iOS 11, tvOS 11, watchOS 4 to match DeviceKit.  Removed Testable protocol since it doesn't really make sense.  Figured out how to conditionally include platform requirement for Swift Playgrounds without modifying module requirement.

## v1.0.8 2024-07-11
Moved all URLRequest functions into Network code and gated around a FoundationNetworking import check for Linux which may or may not include this.  Fixed target versions (Xcode project).

## v1.0.7 2024-07-10
Removed color logging static variable from DeviceLevel and moved to Color package instead.  Added compiler checks so logical functions can work in iOS 13 but the UI mostly requires iOS 15.

## v1.0.6 2024-07-09
Broke macOS and watchOS with last update.  Re-worked TabView Backport to be more compatible and easier.  Added some preview tests.

## v1.0.5 2024-07-09
Updated Xcode minimum versions to match package.  Added Backport .overlay and .foregroundStyle and .background for older tvOS.

## v1.0.4 2024-07-08
Attempted to fix issues with Linux compatibility (swapped legacyData around so extension of URLRequest instead of URLSession).  Added additional #if canImport(Combine) checks.

## v1.0.3 2024-07-08
Reduced tvOS version requirements to tvOS 13 (though menu and other UI features are not supported).

## v1.0.2 2024-07-08
Fixed some data race issues and fixed breaking support for watchOS and Linux.  Added condition for @Published to ensure compilation on Linux.  Made PostData require a Sendable type and added Sendable conformance to NetworkError.  Fixed sendability of Message to prevent issues using `debug()`.

## v1.0.1 2024-07-07
Fixed missing date in changelog.  Moved DebugLevel.defaultLevel in initializers into nil initializers so can make sure to reference static property not in the initializer.  Changed default color to orange.  Changed several static vars to lets for concurrency safety.  Enabled `main {}` to be used with throwing functions.  Added `.spi.yml` file for Swift Package Index compiler.

## v1.0 2024-07-06
Initial code and features pulled from KuditFrameworks.  Converted CGFloat to Double for more Swifty code.  Broke code up into separate files for clarity since this is all now contained in this module.  Reworked testing framework to throw instead of returning messages that only have utility when there's a problem.



## Known Issues
Known issues and bugs that need to be addressed.

## Roadmap
Planned features and anticipated API changes.  If you want to contribute, this is a great place to start.
- [ ] Add more tests for improved code coverage.
- [ ] Add option to pad function to allow padding on left and use this in function for prefixing with a number of 0s.  Left padding function: https://stackoverflow.com/questions/32338137/padding-a-swift-string-for-printing
- [ ] Update tab view to use backport version that can extend content into safe area but still respects safe area for scrolling and clearing (for Color test app).  Have content of tab view extend into safe area but the contents not completely ignore safe area.
- [ ] Use this answer to create a FullPageTabView that will have the desired behavior and allow setting a color for the selected and deselected (defaults to .primary and .tertiary). Allow overriding symbol on each view by taking the tabItem view if present? https://stackoverflow.com/questions/78472655/swiftui-tabview-safe-area
- [ ] Fix pagination dots not using primary color depending on dark mode (always white).  Perhaps create custom tab view style that is pageTinted(Color).  Add to Compatibility and then update this stack: https://stackoverflow.com/questions/68143240/tabview-dot-index-color-does-not-change
- [ ] Add some shading at the bottom so the pagination dots show and make sure they are above the Kudit LLC to avoid the safe area.
- [ ] Add the new document view controller model for compatibility with iOS 17 and 18 (check Viewer code for reference)
- [ ] Fix tvOS usage of controls within a page view (seems to only control pagination and not buttons inside)
- [ ] Re-work page view on watchOS to use the vertical page view style or perhaps a navigation stack.  Color doesn't look great on watchOS.

## Proposals
This is where proposals can be discussed for potential movement to the roadmap.
- [ ] 1.11.0: Remove Version from OperatingSystemVersion typealias so we don't have to do retroactive conformances?  Is there someplace where OperatingSystemVersion is used where a custom Version type would need to be bridged?
- [ ] Have debugSuppress suppress all messages except expect debug messages which should always print normally.
- [ ] Debug: see if there's a way to add interpolation as a parameter to customize the output format.  Perhaps using a debug output formatter object that can be set?
- [ ] Regroup String to better apply to StringProtocol and String seperately.  Also figure out how to optimize trim functions by returning Substrings?
- [ ] Debug: allow setting a closure that will pre-process debug statements to allow for injection in debug statements?
- [ ] Protocol for a DataStore synced ObservableObject that will automatically add property wrappers for @DataStoreBacked to properties that aren't ignored? may be too difficult (add in a future path perhaps with macros to automatically synthesize code and coding keys etc??  Macros aren't easily able to be written like property wrappers, so this may not happen.)

TODO include configuration to pipe error and warnings to stderror for use in command line applications.
Create an example Command line app that can be built and run.  Create specialized target?
/**
extension CommandLine {

    static var progName: String {
        return String(cString: getprogname())
    }

    struct File: TextOutputStream {

        static let stdout = Self(FileHandle.standardOutput)
        static let stderr = Self(FileHandle.standardError)

        init(_ file: FileHandle) { self.file = file }

        let file: FileHandle

        func write(_ string: String) {
            self.file.write( .init(string.utf8) )
        }
    }

    enum ToolError : Error {
        case usage
        case silent
    }
}

extension TextOutputStream where Self == CommandLine.File {
    static var stdout: CommandLine.File { get { CommandLine.File.stdout } set { } }
    static var stderr: CommandLine.File { get { CommandLine.File.stderr } set { } }
}

func mainThrowing() throws {
    let mode = CommandLine.arguments.dropFirst(1).first
    let name = CommandLine.arguments.dropFirst(2).first
    switch mode {
    case "host": runAsHost(name: name)
    case "client": runAsClient(name: name)
    default: throw CommandLine.ToolError.usage
    }
}

func main() -> Never {
    do {
        try mainThrowing()
        exit(EXIT_SUCCESS)
    } catch CommandLine.ToolError.usage {
        print("usage: \(CommandLine.progName) host <name>", to: &.stderr)
        print("       \(CommandLine.progName) client <name>", to: &.stderr)
    } catch CommandLine.ToolError.silent {
        // do nothing
    } catch {
        print("error: \(error)", to: &.stderr)
    }
    exit(EXIT_FAILURE)
}

**/


Add in layout backport:
// TODO: #warning("Create wrapping HStack that can specify the min and max number of items per row and bases on available space/proposed space to determine whether to break up or not.  Have layout that does vertical if not enough horizontal space (can use to flow layout on Apple Watch and tight space vs wider iPad spaces)")
// TODO: #warning("Create ViewThatFitsBackport that will use ViewThatFits in new version or will use Geometry readers to determine in older iOS < 16.  https://useyourloaf.com/blog/swiftui-view-that-fits/")
Consider adding compatibility layout changes to address presentation on Apple Watch and small screens: https://github.com/sampettersson/Placement.

Use @autoclosures to create protocols for Defaultable that can be initialized with a default value (like Color) whenever they have failable initializers.
https://www.swiftbysundell.com/articles/using-autoclosure-when-designing-swift-apis/

## Reminders:
Static class vars/lets are done lazily.

```swift
#warning("Can be used to create a compiler warning.")
```

If get error TypeAlias is not available in Module.Module, convert to struct and seems to fix it.  Public top-level typealiases seem to cause issues.

Test including capabilities for compatibility in a project that doesn't have entitlements that doesn't use the user default

Can test Linux by changing `canImport(Combine)` to `canImport(CombineBAD)`

Add deprecated tests and suppress warnings in tests using:
```swift
#if compiler(>=6.4)
@diagnose(DeprecatedDeclaration, as: ignored) // Suppress deprecation warnings so that we can test deprecated code
#endif
// test function that tests deprecations
```

## Legacy Reference
NOTE: Version needs to be updated in the following places:
- [ ] Xcode project version (in build settings - normal and watch targets should inherit)
- [ ] Package.swift iOSApplication product displayVersion.
- [ ] Compatibility.version constant (must be hard coded since inaccessible in code)
- [ ] Update changelog and tag with matching version in GitHub.
