// TODO: Once Swift Testing is available, can re-write all this code into test classes that conform to Swift Testing so that we can also run code in Previews and Test Applications?  Use macros to duplicate #expect( functionality syntax?  Or can we use somehow in UI still?
public typealias TestClosure = @Sendable () async throws -> Void

/// An expectation failure that retains the original source location.
public struct TestFailure: Error, Sendable, CustomStringConvertible {
    public let message: String
    public let source: SourceContext

    /// Caller-capturing convenience that preserves the source of a naked `TestFailure("...")` call.
    public init(_ message: String, file: String = #file, function: String = #function, line: Int = #line, column: Int = #column) {
        self.init(
            message,
            source: SourceContext(file: file, function: function, line: line, column: column)
        )
    }

    /// Source-forwarding form for callers that have already captured their own call site.
    public init(_ message: String, source: SourceContext) {
        self.message = message
        self.source = source
    }

    public var description: String {
        "\(message) [\(source)]"
    }
}

#if canImport(Foundation)
extension TestFailure: LocalizedError {
    public var errorDescription: String? {
        description
    }
}
#endif

// This could be anything, not necessary a struct or class, so if we need this, have a list of tests rather than a Testable object
//// don't make this public to avoid compiling test stuff into framework, however, do make public so apps can add in their own tests.
//public protocol Testable {
//    // actor isolated since each Test is @MainActor isolated due to being an ObservableObject.
//    @available(watchOS 6, *)
//    @MainActor static var tests: [Test] { get }
//}

// TODO: NEXT: Convert these to Testing expectations so we don't have to write custom error descriptions.  Also move to Test static method that is shadowed in the global space.
/// Sets an expectation for a reusable Compatibility test.
///
/// The source location defaults mirror Swift Testing's diagnostics while remaining callable from
/// live applications, previews, older systems, and test runners that do not provide Swift Testing.
/// Captures call site by default
public func expect(_ condition: Bool, _ debugString: String? = nil, file: String = #file, function: String = #function, line: Int = #line, column: Int = #column) throws {
    try expect(
        condition,
        debugString,
        source: SourceContext(file: file, function: function, line: line, column: column)
    )
}

/// Source-forwarding form for reusable expectation helpers.
public func expect(_ condition: Bool, _ debugString: String? = nil, source: SourceContext) throws {
    guard condition else {
        let message = debugString ?? "Expectation failed"
        Compatibility.debug(message, level: .ERROR, source: source)
        throw TestFailure(message, source: source)
    }
}

/// Requires two equatable values to be equal and reports both values when they differ.
///
/// - Parameters:
///   - actual: The value produced by the code under test.
///   - expected: The value the test requires.
///   - message: Optional context appended to the generated actual-versus-expected diagnostic.
public func expectEqual<Value: Equatable>(_ actual: Value, _ expected: Value, _ message: String? = nil, file: String = #file, function: String = #function, line: Int = #line, column: Int = #column) throws {
    try expectEqual(
        actual,
        expected,
        message,
        source: SourceContext(file: file, function: function, line: line, column: column)
    )
}

/// Source-forwarding form for APIs that already captured the original comparison call site.
public func expectEqual<Value: Equatable>(_ actual: Value, _ expected: Value, _ message: String? = nil, source: SourceContext) throws {
    // Build the comparison text here so UI runs receive the same useful values that Swift Testing displays.
    let context = message.map { " \($0)" } ?? ""
    try expect(
        actual == expected,
        "Expected \(String(reflecting: expected)), but received \(String(reflecting: actual)).\(context)",
        source: source
    )
}

/// Requires two equatable values to differ and reports the shared value when they do not.
public func expectNotEqual<Value: Equatable>(_ actual: Value, _ unexpected: Value, _ message: String? = nil, file: String = #file, function: String = #function, line: Int = #line, column: Int = #column) throws {
    try expectNotEqual(
        actual,
        unexpected,
        message,
        source: SourceContext(file: file, function: function, line: line, column: column)
    )
}

/// Source-forwarding form for APIs that already captured the original comparison call site.
public func expectNotEqual<Value: Equatable>(_ actual: Value, _ unexpected: Value, _ message: String? = nil, source: SourceContext) throws {
    // Include the unexpected value so a failure remains actionable outside a debugger.
    let context = message.map { " \($0)" } ?? ""
    try expect(
        actual != unexpected,
        "Expected a value other than \(String(reflecting: unexpected)), but received it.\(context)",
        source: source
    )
}

// NOTE: Really wish there was a way of writing a possibly async function or doing this using a generic so we don't have to duplicate code.
// TODO: Find a way to prevent conflicts here when run simultaneously.  This really should only be used for testing.
/// Suppress debug messages during this execution block.  Allows fetching the debug string as normal.
public func debugSuppress(_ block: () throws -> Void) rethrows {
    let log = Compatibility.settings.debugLog
    #if canImport(Foundation)
    let suppressThread = Thread.current // restrict the silencing to this thread/closure assuming no background tasks are doing printing
    #endif
    Compatibility.settings.debugLog = { message in
        #if canImport(Foundation)
        if Thread.current != suppressThread {
            log(message) // do normal logging
        }
        #else
        log(message)
        #endif
    }
    defer {
        Compatibility.settings.debugLog = log
    }
    try block()
}
/// Suppress debug messages during this async execution block.  Allows fetching the debug string as normal.
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *) // due to Concurrency
//@MainActor
public func debugSuppress(_ block: () async throws -> Void) async rethrows {
    let log = Compatibility.settings.debugLog
    // unable to get thread in async functions so just ignore and hope it doesn't run concurrently interrupting other debug messages.
    Compatibility.settings.debugLog = { _ in }
    defer {
        Compatibility.settings.debugLog = log
    }
    try await block()
}

// Testing is only supported with Swift 5.9+
#if compiler(>=5.9)

/// Controls whether a reusable test may overlap other reusable tests.
public enum TestExecutionMode: Sendable, Equatable {
    case parallel
    case serialized
}

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
private actor TestExecutionGate {
    static let shared = TestExecutionGate()

    private var activeParallelCount = 0
    private var serializedRunning = false
    private var parallelWaiters: [CheckedContinuation<Void, Never>] = []
    private var serializedWaiters: [CheckedContinuation<Void, Never>] = []

    func acquire(_ mode: TestExecutionMode) async {
        switch mode {
        case .parallel:
            if !serializedRunning && serializedWaiters.isEmpty {
                activeParallelCount += 1
                return
            }
            await withCheckedContinuation { continuation in
                parallelWaiters.append(continuation)
            }

        case .serialized:
            if !serializedRunning && activeParallelCount == 0 {
                serializedRunning = true
                return
            }
            await withCheckedContinuation { continuation in
                serializedWaiters.append(continuation)
            }
        }
    }

    func release(_ mode: TestExecutionMode) {
        switch mode {
        case .parallel:
            activeParallelCount -= 1
            if activeParallelCount == 0 {
                resumeWaitingTests()
            }

        case .serialized:
            serializedRunning = false
            resumeWaitingTests()
        }
    }

    private func resumeWaitingTests() {
        if !serializedWaiters.isEmpty {
            serializedRunning = true
            serializedWaiters.removeFirst().resume()
            return
        }

        let waiters = parallelWaiters
        parallelWaiters.removeAll()
        activeParallelCount += waiters.count
        for waiter in waiters {
            waiter.resume()
        }
    }
}

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
private struct TestExecution: Sendable {
    let title: String
    let source: SourceContext
    let setUp: TestClosure?
    let test: TestClosure
    let tearDown: TestClosure?
    let mode: TestExecutionMode

    func perform() async throws {
        await TestExecutionGate.shared.acquire(mode)
        do {
            try await performLifecycle()
            await TestExecutionGate.shared.release(mode)
        } catch {
            await TestExecutionGate.shared.release(mode)
            throw error
        }
    }

    private func performLifecycle() async throws {
        var primaryError: (any Error)?

        do {
            try await setUp?()
            try await test()
        } catch {
            primaryError = normalized(error)
        }

        do {
            try await tearDown?()
        } catch {
            let teardownError = normalized(error)
            if let primaryError {
                debug("\(title) teardown also failed: \(teardownError)", level: .ERROR)
                throw primaryError
            }
            throw teardownError
        }

        if let primaryError {
            throw primaryError
        }
    }

    private func normalized(_ error: any Error) -> any Error {
        if error is TestFailure {
            return error
        }
        return TestFailure("\(title) failed: \(error)", source: source)
    }
}

// Test Handlers
@MainActor
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
/// A reusable named test that can run in Compatibility's live UI or an external test framework.
///
/// `TestCase` intentionally borrows XCTest's familiar terminology, but it is not an
/// `XCTestCase` subclass or a drop-in replacement. Each value describes one closure-based test,
/// while optional setup and teardown closures provide lightweight lifecycle hooks.
public final class TestCase: ObservableObject, @unchecked Sendable {
    private final class WeakReference<T: AnyObject>: @unchecked Sendable {
        weak var value: T?

        init(_ value: T?) {
            self.value = value
        }
    }

    public enum TestProgress: Sendable {
        case notStarted
        case running
        case pass
        case fail(String) // for error message
        public var symbol: String {
            switch self {
            case .notStarted:
                return "❇️"
            case .running:
                return "🔄"
            case .pass:
                return "✅"
            case .fail:
                return "⛔"
            }
        }
        public var errorMessage: String? {
            if case let .fail(string) = self {
                return string
            }
            return nil
        }
    }
    public let title: String
    public let source: SourceContext
    public let executionMode: TestExecutionMode
    public let setUp: TestClosure?
    public var test: TestClosure
    public let tearDown: TestClosure?
    /// Source-compatible name for the test closure.
    ///
    /// `test` reads more naturally beside `setUp` and `tearDown`, while `task` remains available
    /// because it was public before `TestCase` adopted lifecycle terminology.
    @available(*, deprecated, renamed: "test")
    public var task: TestClosure {
        get { test }
        set { test = newValue }
    }
    @Published public var progress: TestProgress = .notStarted

    /// Creates a reusable test with optional lifecycle closures while capturing its declaration site.
    public convenience init(
        _ title: String,
        executionMode: TestExecutionMode = .parallel,
        setUp: TestClosure? = nil,
        test: @escaping TestClosure,
        tearDown: TestClosure? = nil,
        file: String = #file,
        function: String = #function,
        line: Int = #line,
        column: Int = #column
    ) {
        self.init(
            title,
            executionMode: executionMode,
            setUp: setUp,
            test: test,
            tearDown: tearDown,
            source: SourceContext(file: file, function: function, line: line, column: column)
        )
    }

    /// Source-forwarding form for callers that already captured the declaration site.
    /// Teardown is attempted even when setup or the test throws, matching the cleanup expectation
    /// familiar from XCTest without claiming `XCTestCase` API or inheritance compatibility.
    public init(
        _ title: String,
        executionMode: TestExecutionMode = .parallel,
        setUp: TestClosure? = nil,
        test: @escaping TestClosure,
        tearDown: TestClosure? = nil,
        source: SourceContext
    ) {
        self.title = title
        self.source = source
        self.executionMode = executionMode
        self.setUp = setUp
        self.test = test
        self.tearDown = tearDown
    }

    /// Creates a reusable test without separate setup or teardown work.
    public convenience init(
        _ title: String,
        executionMode: TestExecutionMode = .parallel,
        file: String = #file,
        function: String = #function,
        line: Int = #line,
        column: Int = #column,
        _ test: @escaping TestClosure
    ) {
        self.init(
            title,
            executionMode: executionMode,
            test: test,
            source: SourceContext(file: file, function: function, line: line, column: column)
        )
    }

    /// Source-forwarding trailing-closure form.
    public convenience init(
        _ title: String,
        executionMode: TestExecutionMode = .parallel,
        source: SourceContext,
        _ test: @escaping TestClosure
    ) {
        self.init(title, executionMode: executionMode, test: test, source: source)
    }

    private var execution: TestExecution {
        TestExecution(
            title: title,
            source: source,
            setUp: setUp,
            test: test,
            tearDown: tearDown,
            mode: executionMode
        )
    }

    /// Executes the test closure directly for an external test framework.
    ///
    /// Swift Testing and XCTest adapters should prefer this awaited path because thrown expectation
    /// failures retain the external runner's native test context without polling observable UI state.
    public func execute() async throws {
        try await execution.perform()
    }

    @available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
    public func run() {
        if case .running = progress {
            return
        }

        let execution = execution
        let weakSelf = WeakReference(self)
        progress = .running

        Task.detached(priority: .userInitiated) {
            do {
                try await execution.perform()
                await MainActor.run {
                    weakSelf.value?.progress = .pass
                }
            } catch {
                let message = String(describing: error)
                debug(message, level: .ERROR)
                await MainActor.run {
                    weakSelf.value?.progress = .fail(message)
                }
            }
        }
    }

    public func isFinished() -> Bool {
        switch progress {
        case .pass, .fail:
            return true
        default:
            return false
        }
    }

    public func succeeded() -> Bool {
        switch progress {
        case .pass:
            return true
        default:
            return false
        }
    }

    public var errorMessage: String? {
        progress.errorMessage
    }

    public var description: String {
        var errorString = ""
        if let errorMessage = progress.errorMessage {
            errorString = "\n\t\(errorMessage)"
        }
        return "\(progress): \(title)\(errorString)"
    }
}

/// The original test type name retained for source compatibility with Compatibility 1.16.
///
/// Use ``TestCase`` in new code to avoid colliding with Swift Testing's `Test` type.
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
@available(*, deprecated, renamed: "TestCase")
public typealias Test = TestCase

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
public extension TestCase {
    static func dummyAsyncThrows() async throws {
    }
}

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
public extension TestCase {
    /// Every reusable Compatibility test, grouped in deterministic display and execution order.
    ///
    /// This is the package's canonical test catalog. The in-app UI and Swift Testing bridge both
    /// consume this property so a test is authored once and remains runnable in either environment.
    @MainActor
    static let namedTests: OrderedDictionary<String, [TestCase]> = {
        var tests: OrderedDictionary = [
            "Expectation Tests": [
                TestCase("Equality diagnostics") {
                    // Exercise the public comparison helpers on their success paths without intentionally failing the shared suite.
                    try expectEqual(["Compatibility", "TestCase"], ["Compatibility", "TestCase"])
                    try expectNotEqual(Compatibility.version, Version("0.0.0"))
                },
            ],
            "Introspection Tests": introspectionTests,
            "String Tests": String.tests,
            "Dictionary Tests": dictionaryTests,
            "Mixed Type Field Tests": MixedTypeField.tests,
            "Version Tests": Version.tests,
            "Module Tests": moduleTests,
            "Enum Tests": CloudStatus.tests,
            "Int Tests": Int.tests,
            "Double Tests": Double.tests,
            "Collection Tests": collectionTests,
            "Debug Tests": DebugLevel.tests,
            "Application Tests": Application.tests,
        ]
#if DEBUG
        tests["Deprecated API Tests"] = DeprecatedAPITests.tests
#endif
#if canImport(Foundation)
        tests.merge([
            "Coding Tests": codingTests,
        ]) { current, _ in current }
#endif
#if canImport(Foundation)
        tests["Angle Tests"] = Angle.tests
        tests["Bundle Tests"] = Bundle.tests
        tests["DataStore Tests"] = DataStoreType.tests
#if canImport(CoreML)
		// NSUbiquitousKeyValueStore is unavailable on watchOS before watchOS 9.
		if #available(watchOS 9, *) {
            tests["DataStore Tests", default: []] += NSUbiquitousKeyValueStore.dataStoreTests
		}
#endif
        tests["File Manager Tests"] = FileManager.tests
        #if os(macOS)
        // Run the POSIX fallback directly even on hosts that normally use Process.run().
        tests["Legacy Shell Tests"] = legacyShellTests
        #endif
        tests["Pasteboard Tests"] = Pasteboard.tests
#if canImport(SwiftUI) && canImport(Combine) && compiler(>=5.9) && canImport(Foundation)
        tests["CloudStorageSync Tests"] = CloudStorageSync.tests
        tests["CloudStorage Tests"] = CloudStorageTests.tests
        if #available(iOS 15, macOS 12, tvOS 15, watchOS 9, *) {
            tests["DataStore Model Tests"] = DataStoreTestModel.tests
        }
        tests["Backport Tests"] = Glass.tests + Backport<Any>.tests + Backport<Any>.disclosureGroupTests
        tests["Backport Button Style Tests"] = BackportButtonStyle.tests
        tests["Environment View Tests"] = EnvironmentsView.tests
#endif
#if canImport(SwiftUI)
        tests["Safe Area Tests"] = Backport<Any>.safeAreaTests
        tests["Symbol Tests"] = SymbolCompatibilityTests.tests
#endif
        tests["CharacterSet Tests"] = CharacterSet.tests
        tests["URL Tests"] = URL.tests
        tests["Date Tests"] = Date.tests
#if canImport(Combine) || canImport(FoundationNetworking)
        // FoundationNetworking supplies URLSession through libcurl on Linux.
        tests["Network Tests"] = PostData.tests
#endif
#endif
        tests["Threading Tests"] = Compatibility.threadingTests
        return tests
    }()
}

@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
public extension Compatibility {
    /// Compatibility's global test catalog.
    @MainActor
    static var tests: OrderedDictionary<String, [TestCase]> {
        TestCase.namedTests
    }
}

#if canImport(SwiftUI) && canImport(Foundation)
import SwiftUI
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
#Preview {
    TestsListView(tests: Compatibility.threadingTests + Int.tests)
}
#endif
#endif

#if DEBUG && compiler(>=5.9)
/// Exercises deprecated source-compatibility APIs in Debug builds without allowing their warnings to hide other diagnostics.
@available(iOS 13, macOS 10.15, tvOS 13, watchOS 6, *)
@MainActor
enum DeprecatedAPITests {
	#if compiler(>=6.4)
	@diagnose(DeprecatedDeclaration, as: ignored)
	#endif
	private static func checkLegacyFoundationAPIs() throws {
		var environment = Build.Environment.allCases[0]
		environment.rotate()
		try expect(environment == Build.Environment.allCases[1])

		let versions: [Version] = ["1.2", "2.0", "1.2"]
		try expect(versions.asStringArray == ["1.2", "2.0", "1.2"])
		let converted = Version(operatingSystemVersion: Version("3.4"))
		try expect(converted == Version("3.4"))
		try expect(converted.operatingSystemVersion == converted)

		try expect([1, 2, 3].randomItem.isMultiple(of: 1))
		try expect([1, 2, 3].indexOf(item: 2) == 1)
		let values = ["first": 1, "second": 2]
		try expect(values.key(for: 2) == "second")

		let date = Date(timeIntervalSince1970: 0)
		let dateFormatter = DateFormatter()
		dateFormatter.locale = Locale(identifier: "en_US_POSIX")
		dateFormatter.timeZone = .current
		dateFormatter.dateFormat = String.mysqlDateFormat
		let expectedFormattedDate = dateFormatter.string(from: date)
		try expect(date.isOlderThanDays(-1))
		try expect(date.isOlderThanHours(-1))
		try expect(date.isOlderThanSeconds(-1))
		try expect(date.string(withFormat: String.mysqlDateFormat) == expectedFormattedDate)
		if #available(macOS 12, *) {
			try expect(date.formatted(String.mysqlDateFormat) == expectedFormattedDate)
		}
		#if canImport(Combine)
		if #available(iOS 15, macOS 12, tvOS 15, watchOS 8, *) {
			_ = date.string(withStyle: .short)
		}
		#endif
		let parsed = Date(dateString: "2024-01-02", format: "yyyy-MM-dd")
		try expect(parsed.mysqlDate == "2024-01-02")

		let filename = "report.archive.tar"
		try expect(filename.fileBasename == "report.archive")
		try expect(filename.fileExtension == "tar")
		try expect("{\"ok\":true}".JSONObject as? [String: Bool] == ["ok": true])
		try expect(1.byteString.isEmpty == false)
		try expect(URL(fileURLWithPath: "/a") < URL(fileURLWithPath: "/b"))

		let manager = FileManager.default
		let fixture = manager.temporaryDirectory.appendingPathComponent("DeprecatedFileManagerTests-\(UUID().uuidString)", isDirectory: true)
		try manager.createDirectory(at: fixture, withIntermediateDirectories: false)
		defer { try? manager.removeItem(at: fixture) }
		try Data().write(to: fixture.appendingPathComponent("visible.txt"))
		let legacyFiles = try manager.files(in: fixture).map(\.lastPathComponent)
		try expect(legacyFiles == ["visible.txt"])
	}

	#if compiler(>=6.4)
	@diagnose(DeprecatedDeclaration, as: ignored)
	#endif
	private static func checkLegacyThreadingAPIs() async throws {
		#if !arch(wasm32) && !hasFeature(Embedded)
		await sleep(seconds: 0)
		let operation: @Sendable () async -> Void = {}
		try await background(operation)
		let throwingOperation: @Sendable () async throws -> Int = { 7 }
		let result = try await background(throwingOperation)
		try expect(result == 7)
		let optionalOperation: @Sendable () async -> Int? = { 8 }
		let optionalResult = await background(optionalOperation)
		try expect(optionalResult == 8)
		delay(0) {}
		#endif
	}

	#if canImport(SwiftUI) && canImport(Combine) && canImport(Foundation)
	#if compiler(>=6.4)
	@diagnose(DeprecatedDeclaration, as: ignored)
	#endif
	private static func checkLegacyTestViewInitializer() {
		_ = AllTestsListView(additionalNamedTests: [:])
	}
	#endif

	#if compiler(>=6.4)
	@diagnose(DeprecatedDeclaration, as: ignored)
	#endif
	private static func checkAlwaysAvailableCompatibilityAPIs() async throws {
		try expect(Compatibility.isDebug == Application.isDebug)
		try expect(Compatibility.isSimulator == Build.isSimulator)
		try expect(Compatibility.isPlayground == Build.isPlayground)
		try expect(Compatibility.isPreview == Build.isPreview)
		try expect(Compatibility.isMacCatalyst == Build.isMacCatalyst)
		try expect(Application.compilerVersion == Build.compilerVersion)
		try expect(Application.swiftVersion == Build.swiftVersion)
		try expect(Application.isRealDevice == Build.isRealDevice)
		try expect(Application.isSimulator == Build.isSimulator)
		try expect(Application.isPlayground == Build.isPlayground)
		try expect(Application.isPreview == Build.isPreview)
		try expect(Application.isMacCatalyst == Build.isMacCatalyst)
		try expect(Application.DEBUG == Build.isDebug)
		try expect(!debugContext(isMainThread: true, file: #file, function: #function, line: #line, column: #column).isEmpty)

		let originalSettings = Compatibility.settings
		var settings = originalSettings
		let oldTimestamp = settings.debugIncludeTimestamp
		defer { Compatibility.settings = originalSettings }
		settings.debugIncludeTimestamp.toggle()
		try expect(settings.debugIncludeTimestamp != oldTimestamp)
		let legacyFormat = settings.debugFormat("Deprecated API test", .OFF, true, false, true, false, #file, #function, #line, #column)
		try expect(!legacyFormat.isEmpty)
		Compatibility.settings = settings

		let legacyTest = TestCase("Deprecated test aliases") {}
		let _: Test = legacyTest
		let legacyTask = legacyTest.task
		try await legacyTask()

		#if canImport(SwiftUI) && canImport(Combine) && canImport(Foundation)
		let legacyDate = Date(string: "1970-01-01 00:00:00")
		try expect(legacyDate.mysqlDate == "1970-01-01")
		#endif
	}

	#if compiler(>=5.9) && canImport(Foundation)
	#if compiler(>=6.4)
	@diagnose(DeprecatedDeclaration, as: ignored)
	#endif
	private static func checkLegacyApplicationCloudProperties() throws {
		let original = Application.iCloudSupported
		defer { Application.iCloudSupported = original }
		let legacy = Compatibility.iCloudSupported
		try expect(legacy == original)
		try expect(Compatibility.iCloudIsEnabled == Application.iCloudIsEnabled)
		try expect(Compatibility.iCloudStatus == Application.iCloudStatus)
	}
	#endif

	static var tests: [TestCase] {
		var result = [
			TestCase("Deprecated compatibility aliases") {
				try await checkAlwaysAvailableCompatibilityAPIs()
			},
		]
		result.append(TestCase("Deprecated Foundation compatibility APIs") {
			try await checkLegacyFoundationAPIs()
		})
		result.append(TestCase("Deprecated threading compatibility APIs") {
			try await checkLegacyThreadingAPIs()
		})
		#if compiler(>=5.9) && canImport(Foundation)
		result.append(TestCase("Deprecated iCloud compatibility aliases") {
			try await checkLegacyApplicationCloudProperties()
		})
		#endif
		#if canImport(SwiftUI) && canImport(Combine) && canImport(Foundation)
		result.append(TestCase("Deprecated test view initializer") {
			await checkLegacyTestViewInitializer()
		})
		#endif
		return result
	}
}
#endif
