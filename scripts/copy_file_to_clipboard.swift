import Cocoa
import Foundation

guard CommandLine.arguments.count > 1 else {
    fputs("Usage: copy_file_to_clipboard <file_path>\n", stderr)
    exit(1)
}

let path = CommandLine.arguments[1]
let fileURL = URL(fileURLWithPath: (path as NSString).expandingTildeInPath)

guard FileManager.default.fileExists(atPath: fileURL.path) else {
    fputs("ERROR: File not found at \(fileURL.path)\n", stderr)
    exit(1)
}

let pb = NSPasteboard.general
pb.clearContents()
let nsURL = fileURL as NSURL
if pb.writeObjects([nsURL]) {
    print("SUCCESS: Copied \(fileURL.path) to clipboard")
    exit(0)
} else {
    fputs("ERROR: Failed to copy \(fileURL.path) to clipboard\n", stderr)
    exit(1)
}
