import Cocoa

// UI 문구: 시스템 언어가 한국어면 한국어, 그 외에는 영어
let isKorean = (Locale.preferredLanguages.first ?? "").hasPrefix("ko")
func L(_ en: String, _ ko: String) -> String { isKorean ? ko : en }
let dropHint = L("Drag a .exe file\nhere", "여기로 .exe 파일을\n드래그하세요")

// 드래그 드롭을 받는 뷰
class DropView: NSView {
    let label = NSTextField(labelWithString: "")
    override init(frame: NSRect) {
        super.init(frame: frame)
        registerForDraggedTypes([.fileURL])
        wantsLayer = true
        layer?.backgroundColor = NSColor(calibratedWhite: 0.12, alpha: 1).cgColor
        label.stringValue = dropHint
        label.alignment = .center
        label.font = NSFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        label.maximumNumberOfLines = 3
        label.translatesAutoresizingMaskIntoConstraints = false
        addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: centerXAnchor),
            label.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    required init?(coder: NSCoder) { fatalError() }

    override func draggingEntered(_ s: NSDraggingInfo) -> NSDragOperation {
        layer?.backgroundColor = NSColor(calibratedRed: 0.1, green: 0.35, blue: 0.6, alpha: 1).cgColor
        return .copy
    }
    override func draggingExited(_ s: NSDraggingInfo?) {
        layer?.backgroundColor = NSColor(calibratedWhite: 0.12, alpha: 1).cgColor
    }
    override func performDragOperation(_ s: NSDraggingInfo) -> Bool {
        layer?.backgroundColor = NSColor(calibratedWhite: 0.12, alpha: 1).cgColor
        guard let urls = s.draggingPasteboard.readObjects(forClasses: [NSURL.self], options: nil) as? [URL] else { return false }
        for url in urls { runExe(url) }
        return true
    }

    func runExe(_ url: URL) {
        // 번들 안의 wine 사용
        let wine = Bundle.main.bundleURL
            .appendingPathComponent("Contents/Resources/wine/bin/wine")
        let dir = url.deletingLastPathComponent()
        label.stringValue = L("Running...", "실행 중...") + "\n\(url.lastPathComponent)"
        let p = Process()
        p.executableURL = wine
        p.arguments = [url.path]
        p.currentDirectoryURL = dir
        var env = ProcessInfo.processInfo.environment
        env["WINEDEBUG"] = "-all"
        p.environment = env
        do {
            try p.run()
        } catch {
            let a = NSAlert(); a.messageText = L("Failed to run", "실행 실패"); a.informativeText = "\(error)"; a.runModal()
        }
        DispatchQueue.main.asyncAfter(deadline: .now()+3) {
            self.label.stringValue = dropHint
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    func applicationDidFinishLaunching(_ n: Notification) {
        let rect = NSRect(x: 0, y: 0, width: 420, height: 300)
        window = NSWindow(contentRect: rect,
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered, defer: false)
        window.title = "SOJU"
        window.center()
        window.contentView = DropView(frame: rect)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        // 첫 실행 시 Wine 프리픽스 백그라운드 자동 초기화
        let home = FileManager.default.homeDirectoryForCurrentUser.appendingPathComponent(".wine")
        if !FileManager.default.fileExists(atPath: home.path) {
            DispatchQueue.global().async {
                let wineboot = Bundle.main.bundleURL.appendingPathComponent("Contents/Resources/wine/bin/wineboot")
                let p = Process(); p.executableURL = wineboot; p.arguments = ["--init"]
                var e = ProcessInfo.processInfo.environment; e["WINEDEBUG"] = "-all"; p.environment = e
                try? p.run(); p.waitUntilExit()
            }
        }
    }
    // 파일을 앱 아이콘에 드롭해도 실행
    func application(_ s: NSApplication, open urls: [URL]) {
        if let dv = window?.contentView as? DropView { for u in urls { dv.runExe(u) } }
    }
    func applicationShouldTerminateAfterLastWindowClosed(_ s: NSApplication) -> Bool { true }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()
