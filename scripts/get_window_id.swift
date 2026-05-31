import Cocoa
import CoreGraphics
import Foundation

guard CommandLine.arguments.count > 1 else {
    fputs("Usage: get_window_id <app_name>\n", stderr)
    exit(1)
}

let targetApp = CommandLine.arguments[1]
let options = CGWindowListOption(arrayLiteral: .excludeDesktopElements, .optionOnScreenOnly)
guard let windowListInfo = CGWindowListCopyWindowInfo(options, kCGNullWindowID) as? [[String: AnyObject]] else {
    fputs("ERROR: Failed to get window list\n", stderr)
    exit(1)
}

for info in windowListInfo {
    if let ownerName = info[kCGWindowOwnerName as String] as? String,
       let windowID = info[kCGWindowNumber as String] as? Int {
        if ownerName.lowercased() == targetApp.lowercased() {
            print(windowID)
            exit(0)
        }
    }
}

fputs("ERROR: Window for '\(targetApp)' not found\n", stderr)
exit(1)
