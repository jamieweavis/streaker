// Takes the website screenshot: the posed app (see src/app/screenshot.rs) with plenty of desktop
// around it, and only Streaker's icon in the menu bar whatever else is there. Built and
// run by scripts/screenshot.sh.
//
//   website-screenshot <app pid> <icon left> <icon width> <output.png>
import AppKit
import ScreenCaptureKit
import UniformTypeIdentifiers

/// The size of the screenshot in points, so 1920x1200 pixels on a 2x display.
let size = CGSize(width: 960, height: 600)
/// How far the open icon's highlight reaches either side of it, in points.
let highlight: CGFloat = 6

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data("\(message)\n".utf8))
    exit(1)
}

let arguments = CommandLine.arguments
guard arguments.count == 5, let pid = pid_t(arguments[1]), let iconLeft = Double(arguments[2]),
      let iconWidth = Double(arguments[3])
else { fail("usage: website-screenshot <app pid> <icon left> <icon width> <output.png>") }
let output = URL(filePath: arguments[4])

// Capturing needs a connection to the window server, which this makes.
_ = NSApplication.shared
guard let screen = NSScreen.screens.first,
      let displayID = screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID
else { fail("No main display") }
let scale = screen.backingScaleFactor

let content = try await SCShareableContent.excludingDesktopWindows(false, onScreenWindowsOnly: true)
guard let display = content.displays.first(where: { $0.displayID == displayID }) else {
    fail("ScreenCaptureKit doesn't list the main display")
}

// The preferences window and the tray menu, without the icon's own window in the menu bar.
let barHeight = screen.frame.maxY - screen.visibleFrame.maxY
let app = content.windows.filter {
    $0.owningApplication?.processID == pid && $0.isOnScreen && $0.frame.height > barHeight * 2
}
guard app.count >= 2 else { fail("The preferences window and tray menu aren't both open") }
let subject = app.map(\.frame).reduce(CGRect.null) { $0.union($1) }

// Everything is in points from the top left of the main display. The windows go in the middle,
// unless the icon is too close to the edge of the screen for that.
let left = min(max(subject.midX - size.width / 2, 0), screen.frame.width - size.width).rounded()
let region = CGRect(origin: CGPoint(x: left, y: 0), size: size)

// The screenshot as it is, from `screencapture` because ScreenCaptureKit leaves out the windows'
// shadows.
let file = FileManager.default.temporaryDirectory.appending(path: "streaker-\(UUID().uuidString).png")
defer { try? FileManager.default.removeItem(at: file) }
let screencapture = Process()
screencapture.executableURL = URL(filePath: "/usr/sbin/screencapture")
let rect = [region.minX, region.minY, region.width, region.height].map { String(Int($0)) }.joined(separator: ",")
screencapture.arguments = ["-x", "-R\(rect)", file.path]
try screencapture.run()
screencapture.waitUntilExit()
guard let source = CGImageSourceCreateWithURL(file as CFURL, nil),
      let everything = CGImageSourceCreateImageAtIndex(source, 0, nil)
else { fail("Couldn't take the screenshot") }

// The same without the menu bar: only the wallpaper and the shading macOS puts behind the menu bar
// ("underbelly").
let background = content.windows.filter {
    $0.frame.origin == .zero
        && ($0.title == "underbelly"
            || ($0.title == "Wallpaper" && $0.owningApplication?.bundleIdentifier == "com.apple.WindowManager"))
}
guard background.contains(where: { $0.title == "Wallpaper" }) else { fail("Couldn't find the wallpaper") }
let config = SCStreamConfiguration()
config.sourceRect = region
config.width = Int(region.width * scale)
config.height = Int(region.height * scale)
config.showsCursor = false
config.captureResolution = .best
let desktop: CGImage = try await SCScreenshotManager.captureImage(
    contentFilter: SCContentFilter(display: display, including: background), configuration: config)

guard let context = CGContext(
    data: nil, width: config.width, height: config.height, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue
) else { fail("Couldn't make a drawing context") }
context.scaleBy(x: scale, y: scale)

/// Draws the part of `image` inside `area`, in points from the bottom left of the screenshot.
func draw(_ image: CGImage, in area: CGRect) {
    context.saveGState()
    context.clip(to: area)
    context.draw(image, in: CGRect(origin: .zero, size: size))
    context.restoreGState()
}

// The screenshot, then the empty desktop over its menu bar, then Streaker's icon back on top.
let menuBar = CGRect(x: 0, y: size.height - barHeight, width: size.width, height: barHeight)
draw(everything, in: CGRect(origin: .zero, size: size))
draw(desktop, in: menuBar)
draw(everything, in: menuBar.intersection(
    CGRect(x: iconLeft - left, y: 0, width: iconWidth, height: size.height).insetBy(dx: -highlight, dy: 0)))

guard let image = context.makeImage(),
      let destination = CGImageDestinationCreateWithURL(output as CFURL, UTType.png.identifier as CFString, 1, nil)
else { fail("Couldn't write \(output.path)") }
CGImageDestinationAddImage(destination, image, nil)
guard CGImageDestinationFinalize(destination) else { fail("Couldn't write \(output.path)") }
