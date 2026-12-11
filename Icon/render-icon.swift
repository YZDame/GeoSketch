// TSQX Canvas app icon. Geometry matches app-icon.svg.
// swift Icon/render-icon.swift Icon/icon_1024.png
import AppKit
let size: CGFloat = 1024
let img = NSImage(size: NSSize(width: size, height: size), flipped: true) { _ in
    let ctx = NSGraphicsContext.current!.cgContext
    ctx.scaleBy(x: 2, y: 2)
    func color(_ hex: UInt32) -> CGColor {
        CGColor(srgbRed: CGFloat((hex >> 16) & 255) / 255,
                green: CGFloat((hex >> 8) & 255) / 255,
                blue: CGFloat(hex & 255) / 255, alpha: 1)
    }
    ctx.setFillColor(color(0xFFFCF5))
    ctx.addPath(CGPath(roundedRect: CGRect(x: 50, y: 50, width: 412, height: 412), cornerWidth: 93, cornerHeight: 93, transform: nil))
    ctx.fillPath()
    let triangles: [[CGPoint]] = [
        [CGPoint(x: 10, y: 61), CGPoint(x: 61, y: 10), CGPoint(x: 82, y: 82)],
        [CGPoint(x: 119, y: 10), CGPoint(x: 170, y: 61), CGPoint(x: 98, y: 82)],
        [CGPoint(x: 170, y: 119), CGPoint(x: 119, y: 170), CGPoint(x: 98, y: 98)],
        [CGPoint(x: 61, y: 170), CGPoint(x: 10, y: 119), CGPoint(x: 82, y: 98)]
    ]
    let colors: [UInt32] = [0x65B8E6, 0x83C78D, 0xD52D36, 0xF2C65D]
    ctx.translateBy(x: 256, y: 256)
    ctx.scaleBy(x: 1.65, y: 1.65)
    ctx.translateBy(x: -90, y: -90)
    for (points, hex) in zip(triangles, colors) {
        ctx.setFillColor(color(hex))
        ctx.beginPath()
        ctx.move(to: points[0])
        for point in points.dropFirst() { ctx.addLine(to: point) }
        ctx.closePath()
        ctx.fillPath()
    }
    return true
}
let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
try rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
