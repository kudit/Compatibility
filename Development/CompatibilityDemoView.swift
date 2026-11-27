//
//  CompatibilityDemoView.swift
//  Compatibility
//
//  Created by Ben Ku on 7/13/24.
//

#if canImport(SwiftUI) && compiler(>=5.9) && canImport(Foundation)
import SwiftUI
import Foundation
@_spi(BackportTesting) import Compatibility

final class DemoFailureCounter: @unchecked Sendable {
    static let shared = DemoFailureCounter()
    private let lock = NSLock()
    private var count = 0

    func next() -> Int {
        lock.lock()
        defer { lock.unlock() }
        count += 1
        return count
    }
}

/// Collects representative visual Compatibility APIs in one scrollable screen so the demo and UI
/// coverage tour exercise the real layouts/modifiers without maintaining a separate tab for each one.
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
@MainActor
struct VisualShowcaseView: View {
    private let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                NavigationLink {
                    TriangleShowcaseView()
                        .backport.accessibilityIdentifier("showcase.triangles.destination")
                } label: {
                    Backport.GroupBox("Triangles") {
                        HStack {
                            ForEach(Edge.allCases, id: \.self) { edge in
                                Triangle(flatEdge: edge)
                                    .fill(.green, strokeBorder: .yellow, lineWidth: 3)
                                    .frame(size: 64)
                            }
                        }
                        .padding()
                    }
                }
                .buttonStyle(.plain)
                .backport.accessibilityIdentifier("showcase.triangles.link")

                NavigationLink {
                    PlacardShowcaseView()
                        .backport.accessibilityIdentifier("showcase.placards.destination")
                } label: {
                    Backport.GroupBox("Placards") {
                        HStack(spacing: 12) {
                            ForEach(0..<4) { index in
                                Placard()
                                    .fill(colors[nth: index], strokeBorder: Color.black, lineWidth: 2)
                                    .aspectRatio(1.4, contentMode: .fit)
                            }
                        }
                        .frame(height: 80)
                        .padding()
                    }
                }
                .buttonStyle(.plain)
                .backport.accessibilityIdentifier("showcase.placards.link")

                NavigationLink {
                    FillAndStrokeTest()
                        .backport.accessibilityIdentifier("showcase.fillStroke.destination")
                } label: {
                    Backport.GroupBox("Fill & Stroke") {
                        HStack {
                            Circle()
                                .fill(.green, strokeBorder: .blue, lineWidth: 8)
                            RoundedRectangle(cornerRadius: 18)
                                .fill(Color.gray, strokeBorder: Color.blue, lineWidth: 5)
                        }
                        .frame(height: 100)
                        .padding()
                    }
                }
                .buttonStyle(.plain)
                .backport.accessibilityIdentifier("showcase.fillStroke.link")

                NavigationLink {
                    EmbossedShowcaseView()
                        .backport.accessibilityIdentifier("showcase.embossed.destination")
                } label: {
                    Backport.GroupBox("Embossed") {
                        HStack(spacing: 24) {
                            Text("Raised")
                                .padding()
                                .backport.background(.gray.opacity(0.25))
                                .embossed()
                            Text("Sharp")
                                .padding()
                                .backport.background(.gray.opacity(0.25))
                                .embossed(offset: 2, blur: 0)
                        }
                        .padding()
                    }
                }
                .buttonStyle(.plain)
                .backport.accessibilityIdentifier("showcase.embossed.link")

                NavigationLink {
                    OverlappingStackShowcaseView()
                        .backport.accessibilityIdentifier("showcase.overlapping.destination")
                } label: {
                    Backport.GroupBox("Overlapping Stacks") {
                        VStack(spacing: 16) {
                            OverlappingHStack {
                                ForEach(0..<8) { index in
                                    Circle()
                                        .fill(colors[nth: index])
                                        .frame(size: 54)
                                }
                            }
                            .frame(height: 60)

                            OverlappingHStack(alignment: .bottom) {
                                ForEach(0..<6) { index in
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colors[nth: index])
                                        .frame(width: 70, height: CGFloat(24 + index * 6))
                                }
                            }
                            .frame(height: 70)

                            HStack(spacing: 20) {
                                overlappingVertical(alignment: .leading)
                                overlappingVertical(alignment: .center)
                                overlappingVertical(alignment: .trailing)
                            }
                            .frame(height: 150)

                            // Exercise the layout's zero- and one-child placement paths as well.
                            OverlappingHStack {
                                ForEach(0..<0) { _ in
                                    Color.clear
                                }
                            }
                            .frame(height: 1)
                            OverlappingHStack {
                                Circle().fill(Color.gray).frame(size: 30)
                            }
                            .frame(height: 32)
                        }
                        .padding()
                    }
                }
                .buttonStyle(.plain)
                .backport.accessibilityIdentifier("showcase.overlapping.link")

                NavigationLink {
                    AdaptiveLayoutsShowcaseView()
                        .backport.accessibilityIdentifier("showcase.adaptive.destination")
                } label: {
                    Backport.GroupBox("Adaptive Layouts") {
                        VStack(spacing: 12) {
                            AdaptiveLayout(orientation: .horizontal) {
                                layoutSample("Portrait branch", color: .blue)
                            } landscape: {
                                layoutSample("Landscape branch", color: .green)
                            }
                            .frame(height: 44)

                            AdaptiveLayout(orientation: .vertical) {
                                layoutSample("Portrait branch", color: .blue)
                            } landscape: {
                                layoutSample("Landscape branch", color: .green)
                            }
                            .frame(height: 44)

                            HStack {
                                AdaptiveLayout {
                                    layoutSample("Adaptive portrait", color: .orange)
                                } landscape: {
                                    layoutSample("Adaptive landscape", color: .purple)
                                }
                                .frame(width: 90, height: 130)

                                AdaptiveLayout {
                                    layoutSample("Adaptive portrait", color: .orange)
                                } landscape: {
                                    layoutSample("Adaptive landscape", color: .purple)
                                }
                                .frame(width: 180, height: 70)
                            }

                            AStack(alignment: .topOrLeading, orientation: .horizontal) { orientation in
                                layoutSample("Top/Leading \(String(describing: orientation))", color: .red)
                                layoutSample("Second item", color: .yellow)
                            }
                            .frame(height: 50)

                            AStack(alignment: .center, orientation: .adaptive) {
                                layoutSample("Adaptive", color: .green)
                                layoutSample("Center", color: .blue)
                            }
                            .frame(height: 60)

                            AStack(alignment: .bottomOrTrailing, orientation: .vertical) {
                                layoutSample("Vertical", color: .purple)
                                layoutSample("Bottom/Trailing", color: .pink)
                            }
                            .frame(height: 90)
                        }
                        .padding()
                    }
                }
                .buttonStyle(.plain)
                .backport.accessibilityIdentifier("showcase.adaptive.link")
            }
            .padding()
        }
        .navigationWrapper()
    }

    @ViewBuilder
    private func overlappingVertical(alignment: HorizontalAlignment) -> some View {
        OverlappingVStack(alignment: alignment) {
            ForEach(0..<5) { index in
                Circle()
                    .fill(colors[nth: index])
                    .frame(width: CGFloat(32 + index * 5), height: 48)
            }
        }
    }

    private func layoutSample(_ title: String, color: Color) -> some View {
        Text(title)
            .font(.caption)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(4)
            .background(color.opacity(0.18))
            .backport.overlay {
                RoundedRectangle(cornerRadius: 6)
                    .stroke(color, lineWidth: 2)
            }
    }
}

/// Interactive examples for APIs implemented in `Backport.swift`. Keeping these examples in their own
/// tab makes the compatibility behavior easier to understand and lets UI tests exercise the controls
/// without first traversing the much taller visual-layout showcase.
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
@MainActor
struct BackportShowcaseView: View {
    @State private var symbolName: SFSymbol? = "cloud.rainbow.crop"
    @State private var backportSelection = 0
    @State private var backportScrollDisabled = false
    // Keep callback results visible so UI tests can verify both Backport.onChange closure variants.
    @State private var onChangeActionStatus = "waiting"
    @State private var onChangeTransitionStatus = "waiting"
    private let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]

    var body: some View {
        GeometryReader { geometry in
            backportContent(width: geometry.size.width)
        }
    }

    @ViewBuilder
    private func backportContent(width: CGFloat) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Backport.GroupBox("Selection-bound Backport.TabView") {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("This version supplies a Binding. The button changes the selected tag programmatically so you can see that the same backported container participates in SwiftUI selection state.")
                            .font(.caption)
                            .fixedSize(horizontal: false, vertical: true)
							.backport.foregroundStyle(Color.gray)

                        Backport.TabView(selection: $backportSelection) {
                            Text("Bound tab zero")
                                .tag(0)
                                .tabItem { Text("Zero") }
                            Text("Bound tab one")
                                .tag(1)
                                .tabItem { Text("One") }
                        }
                        .frame(height: 72)

                        HStack {
                            Text("Bound selection: \(backportSelection)")
                                .backport.accessibilityIdentifier("backport.selection.status")
                            Button("Select \(backportSelection == 0 ? "one" : "zero")") {
                                backportSelection = backportSelection == 0 ? 1 : 0
                            }
                            .backport.accessibilityIdentifier("backport.selection.toggle")
                        }
                    }
                    .padding()
                }

                Backport.GroupBox("Backport.TabView") {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("This example uses Compatibility's Backport.TabView without a selection binding. On current platforms it displays the native SwiftUI TabView; the backport also supplies a usable fallback on older systems such as watchOS 6.")
                            .font(.caption)
                            .fixedSize(horizontal: false, vertical: true)
							.backport.foregroundStyle(Color.gray)

                        Backport.TabView {
                            Text("First unbound tab")
                                .tabItem { Text("First") }
                            Text("Second unbound tab")
                                .tabItem { Text("Second") }
                        }
                        .frame(height: 72)
                    }
                    .padding()
                }

                Backport.GroupBox("SF Symbol image comparison") {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Enter a symbol name to compare Backport.Image with SwiftUI's native image. Both previews use Multicolor rendering.")
                            .font(.caption)
							.backport.foregroundStyle(Color.gray)

                        ClearableTextField(label: "SF Symbol name", text: $symbolName)
                            .frame(maxWidth: 720, alignment: .leading)
                            .backport.textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                            .disableSmartQuotes()
                            .backport.accessibilityIdentifier("backport.symbol.field")

                        // Apply the same Multicolor rendering mode to both paths to isolate Backport behavior.
                        HStack {
                            Backport.Image(systemName: symbolName ?? "questionmark")
                                .closure { view in
                                    if #available(iOS 15, macOS 12, tvOS 15, watchOS 8, visionOS 1, *) {
                                        view.symbolRenderingMode(.multicolor)
                                    } else {
                                        view.foregroundColor(.blue)
                                    }
                                }
                                .font(.largeTitle)
                                .backport.accessibilityIdentifier("backport.symbol.preview")
                            Text("Backport")
                                .font(.caption)

#if os(iOS) || os(macOS) || os(tvOS) || os(watchOS) || os(visionOS)
                            if #available(macOS 11, *) {
                                SwiftUI.Image(systemName: symbolName ?? "questionmark")
                                    .closure { view in
                                        if #available(iOS 15, macOS 12, tvOS 15, watchOS 8, visionOS 1, *) {
                                            view.symbolRenderingMode(.multicolor)
                                        } else {
                                            view.foregroundColor(.blue)
                                        }
                                    }
                                    .font(.largeTitle)
                                    .backport.accessibilityIdentifier("native.symbol.preview")
                                Text("Native")
                                    .font(.caption)
                            }
#endif

                            Text("Current symbol: \(symbolName ?? "<empty>")")
                                .backport.accessibilityIdentifier("backport.symbol.status")
                        }
                    }
                    .padding()
                    .backport.background(.tertiary)
                }
                
                // This gallery intentionally displays several modifiers together. The UI test only
                // needs to render the screen to execute these compatibility branches on macOS.
                Backport.GroupBox("Backport modifier gallery") {
                    VStack(alignment: .leading, spacing: 10) {
                        AStack(alignment: .topOrLeading, spacing: 20) {
                            VStack(alignment: .leading) {
                                Text("Native / Backport")
                                    .font(.caption)
                                Backport<Any>.LabeledContent("Environment", value: "Testing")
                            }
                            VStack(alignment: .leading) {
                                Text("Forced legacy")
                                    .font(.caption)
                                Backport<Any>.legacyLabeledContentForTesting("Environment", value: "Testing")
                            }
                        }
                        .accessibilityElement(children: .contain)
                        .backport.accessibilityIdentifier("backport.labeledContent.gallery")
                        AStack(alignment: .topOrLeading, spacing: 20) {
                            Backport.GroupBox("Native GroupBox") {
                                Text("The platform's native group container.")
                            }
                            Backport<Any>.LegacyGroupBox(
                                content: { Text("The extracted compatibility fallback.") },
                                label: { Text("Legacy GroupBox") }
                            )
                        }
                        .accessibilityElement(children: .contain)
                        .backport.accessibilityIdentifier("backport.groupBox.gallery")
                        Text("AsyncImage fallback probe")
                            .backport.accessibilityIdentifier("backport.asyncImage")
                        AStack(alignment: .topOrLeading, spacing: 20) {
                            VStack {
                                Text("Native / Backport")
                                    .font(.caption)
                                Backport.AsyncImage(url: nil)
                                    .frame(width: 40, height: 40)
                                    .backport.accessibilityIdentifier("backport.asyncImage.view")
                                ProgressView()
                                    .frame(width: 24, height: 24)
                                    .backport.accessibilityIdentifier("backport.nativeProgress.view")
                            }
                            VStack {
                                Text("Forced legacy")
                                    .font(.caption)
                                Backport<Any>.legacyAsyncImageForTesting(url: nil)
                                    .frame(width: 40, height: 40)
                                    .backport.accessibilityIdentifier("backport.legacyAsyncImage.view")
                                Backport<Any>.legacyProgressViewForTesting()
                                    .frame(width: 24, height: 24)
                                    .backport.accessibilityIdentifier("backport.legacyProgress.view")
                            }
                        }
                        .accessibilityElement(children: .contain)
                        .backport.accessibilityIdentifier("backport.nativeLegacy.gallery")
                        Text("Control size changes the button's platform-defined padding and font metrics:")
                            .font(.caption)
                        HStack {
                            Button("Mini") { }.backport.controlSize(.mini)
                            Button("Small") { }.backport.controlSize(.small)
                            Button("Large") { }.backport.controlSize(.large)
                        }
                        .backport.accessibilityIdentifier("backport.controlSize")
                        Text("Other displayed modifier branches")
                            .backport.imageScale(.small)
                            .backport.foregroundStyle(.secondary)
                            .backport.background(Color.yellow.opacity(0.2))
                            .backport.overlay { Text("overlay").font(.caption2) }
                            .backport.accessibilityIdentifier("backport.modifierGallery")
                        Text("Accessibility and selection probes")
                            .backport.backgroundStyle(.background)
                            .backport.textSelection(.enabled)
                            .backport.accessibilityIdentifier("backport.accessibilityGallery")
                    }
                    .padding()
                }

                Backport.GroupBox("Backported scrollDisabled") {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("The numbered items are simply a horizontal scrolling strip. Toggle scrolling off and on to exercise Compatibility's scrollDisabled backport while confirming the content itself is unchanged.")
                            .font(.caption)
                            .backport.foregroundStyle(Color.gray)

                        Toggle("Disable numbered-strip scrolling", isOn: $backportScrollDisabled)
                            .backport.onChange(of: backportScrollDisabled) {
                                onChangeActionStatus = backportScrollDisabled ? "scrolling disabled" : "scrolling enabled"
                            }
                            .backport.onChange(of: backportScrollDisabled) { oldValue, newValue in
                                onChangeTransitionStatus = "\(oldValue) → \(newValue)"
                            }
                            .backport.accessibilityIdentifier("backport.scroll.toggle")
                        Text("Backport onChange action: \(onChangeActionStatus)")
                            .backport.accessibilityIdentifier("backport.onChange.action")
                        Text("Backport onChange values: \(onChangeTransitionStatus)")
                            .backport.accessibilityIdentifier("backport.onChange.values")

                        ScrollView(.horizontal) {
                            HStack {
                                ForEach(0..<12) { index in
                                    Text("\(index)")
                                        .frame(size: 32)
                                        .background(colors[nth: index].opacity(0.25))
                                        .backport.accessibilityIdentifier("backport.scroll.item.\(index)")
                                }
                            }
                        }
                        .backport.accessibilityIdentifier("backport.scroll.strip")
                        // Keep the viewport deliberately narrower than the numbered content so enabled
                        // and disabled scrolling are both visually obvious and mechanically testable.
                        .frame(width: 220, height: 40, alignment: .leading)
                        .backport.scrollDisabled(backportScrollDisabled)
                    }
                    .padding()
                }

            }
            .padding()
            .frame(width: width, alignment: .leading)
        }
    }
}

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
@MainActor
struct CompatibilityDemoView: View {
    static let additionalTests: OrderedDictionary<String, [TestCase]> = [
        "Injected Test": [
            TestCase("FoObar") {
                let foo = "bar"
                try expect(foo == "bar")
            },
            TestCase("Fail Test (should fail)") {
                let runCount = DemoFailureCounter.shared.next()
                try expect(false, "This has run \(runCount) times")
            },
            TestCase("Availability Test") {
                let success: Bool
                if #available(iOS 11, *) {
                    success = true
                } else {
                    debug("Version too old", level: .ERROR)
                    success = false
                }
                try expect(success, "Availability check failed!  Should not be possible to run on older than iOS 11.")
            },
         ]
    ]

    var body: some View {
        TabView {
			CompatibilityEnvironmentTestView()
				.backport.accessibilityIdentifier("demo.compatibility")
				.tabItem {
					Backport.Image(systemName: "gearshape")
					Text("Compatibility")
				}
			if #available(iOS 15, macOS 12, tvOS 15, watchOS 9, *) {
				DataStoreTestView()
					.backport.accessibilityIdentifier("demo.datastore")
					.tabItem {
						Backport.Image(systemName: "externaldrive")
						Text("DataStore")
					}
			}
            // Application tracking has already registered the complete ordered module graph consumed here.
            AllTestsListView(additionalTests: Self.additionalTests)
                .backport.accessibilityIdentifier("demo.allTests")
                .tabItem {
                    Backport.Image(systemName: "checkmark.circle")
                    Text("All Tests")
                }
            RadialTestView()
                .backport.accessibilityIdentifier("demo.radialLayout")
                .tabItem {
                    Backport.Image(systemName: "circle.grid.3x3")
                    Text("Radial Layout")
                }
            RandomBytesTestView()
                .backport.accessibilityIdentifier("demo.randomBytes")
                .tabItem {
                    Backport.Image(systemName: "sparkles")
                    Text("Random Bytes")
                }
            ConvertTestView()
                .backport.accessibilityIdentifier("demo.convert")
                .tabItem {
                    Backport.Image(systemName: "arrow.left.arrow.right")
                    Text("Convert")
                }
            VisualShowcaseView()
                .backport.accessibilityIdentifier("demo.visualShowcase")
                .tabItem {
                    Backport.Image(systemName: "rectangle.3.group")
                    Text("Visual Showcase")
                }
            BackportShowcaseView()
                .backport.accessibilityIdentifier("demo.backport")
                .tabItem {
                    Backport.Image(systemName: "wrench.and.screwdriver")
                    Text("Backport")
                }
            MaterialTestView()
                .backport.accessibilityIdentifier("demo.material")
                .tabItem {
                    Backport.Image(systemName: "wand.and.stars")
                    Text("Material")
                }
        }
        .backport.tabViewStyle(.sidebarAdaptable)
    }
}

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
#Preview {
    CompatibilityDemoView()
}
#endif

