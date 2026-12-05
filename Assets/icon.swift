import AppKit
// Zeichnet das App-Symbol im Bento-Stil: eine Lavendel-Kachel mit getipptem Text, Schreibmarke und grauem Nachsatz,
// darunter eine Pfirsich-Kachel mit Papierstapel und eine Salbei-Kachel mit Tab-Taste.
// Aufruf: swift icon.swift <Ordner.iconset>, danach: iconutil -c icns <Ordner.iconset> -o Nachsatz.icns
let dir = CommandLine.arguments[1]
let ink: UInt32 = 0x35271C
func c(_ v: UInt32, _ a: CGFloat = 1) -> NSColor { NSColor(srgbRed: CGFloat(v >> 16 & 255) / 255, green: CGFloat(v >> 8 & 255) / 255, blue: CGFloat(v & 255) / 255, alpha: a) }

func shadowed(_ blur: CGFloat, _ dy: CGFloat, _ a: CGFloat, _ draw: () -> Void) {
    NSGraphicsContext.saveGraphicsState()
    let sh = NSShadow(); sh.shadowColor = c(0x000000, a); sh.shadowBlurRadius = blur; sh.shadowOffset = CGSize(width: 0, height: -dy); sh.set()
    draw()
    NSGraphicsContext.restoreGraphicsState()
}

/// Abgerundete Kachel mit Verlauf von oben links nach unten rechts.
func tile(_ r: CGRect, _ radius: CGFloat, _ from: UInt32, _ to: UInt32, shadow: (CGFloat, CGFloat, CGFloat)) {
    let p = NSBezierPath(roundedRect: r, xRadius: radius, yRadius: radius)
    shadowed(shadow.0, shadow.1, shadow.2) { c(to).setFill(); p.fill() }
    NSGradient(starting: c(from), ending: c(to))!.draw(in: p, angle: -45)
}

func bar(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ col: NSColor) {
    col.setFill(); NSBezierPath(roundedRect: CGRect(x: x, y: y, width: w, height: h), xRadius: h / 2, yRadius: h / 2).fill()
}

/// Blatt Papier mit drei Zeilen, um seine Mitte gedreht.
func sheet(_ cx: CGFloat, _ cy: CGFloat, _ angle: CGFloat) {
    NSGraphicsContext.saveGraphicsState()
    let t = NSAffineTransform(); t.translateX(by: cx, yBy: cy); t.rotate(byDegrees: angle); t.translateX(by: -cx, yBy: -cy); t.concat()
    let x = cx - 75, y = cy - 92
    shadowed(10, 6, 0.16) { c(0xFFFFFF).setFill(); NSBezierPath(roundedRect: CGRect(x: x, y: y, width: 150, height: 184), xRadius: 14, yRadius: 14).fill() }
    for (lx, ly, lw) in [(26.0, 130.0, 98.0), (26, 100, 78), (26, 70, 90)] { bar(x + lx, y + ly, lw, 14, c(ink, 0.22)) }
    NSGraphicsContext.restoreGraphicsState()
}

func draw(_ px: Int) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let t = NSAffineTransform(); t.scale(by: CGFloat(px) / 1024); t.concat()

    tile(CGRect(x: 100, y: 100, width: 824, height: 824), 190, 0xFBF9F5, 0xECE6DC, shadow: (26, 12, 0.30))
    tile(CGRect(x: 160, y: 480, width: 704, height: 384), 84, 0xE1DCFA, 0xF7F5FF, shadow: (8, 3, 0.06))
    tile(CGRect(x: 160, y: 160, width: 400, height: 288), 84, 0xFFDCC8, 0xFFF4EA, shadow: (8, 3, 0.06))
    tile(CGRect(x: 592, y: 160, width: 272, height: 288), 84, 0xD2E8D9, 0xF2F9F3, shadow: (8, 3, 0.06))

    // Getippter Text, Schreibmarke, grauer Nachsatz
    bar(224, 744, 576, 56, c(ink))
    bar(224, 640, 236, 56, c(ink))
    bar(534, 640, 266, 56, c(ink, 0.25))
    bar(224, 536, 360, 56, c(ink, 0.25))
    bar(484, 604, 26, 128, c(0xB04A24))

    // Papierstapel
    sheet(372, 308, -11)
    sheet(352, 300, 0)

    // Tab-Taste
    shadowed(8, 4, 0.14) { c(0xFFFFFF).setFill(); NSBezierPath(roundedRect: CGRect(x: 632, y: 246, width: 192, height: 116), xRadius: 30, yRadius: 30).fill() }
    let arrow = NSBezierPath()
    arrow.lineWidth = 16; arrow.lineCapStyle = .round; arrow.lineJoinStyle = .round
    arrow.move(to: CGPoint(x: 672, y: 304)); arrow.line(to: CGPoint(x: 764, y: 304))
    arrow.move(to: CGPoint(x: 738, y: 330)); arrow.line(to: CGPoint(x: 764, y: 304)); arrow.line(to: CGPoint(x: 738, y: 278))
    arrow.move(to: CGPoint(x: 786, y: 272)); arrow.line(to: CGPoint(x: 786, y: 336))
    c(ink, 0.78).setStroke(); arrow.stroke()

    // feiner Rand
    let rim = NSBezierPath(roundedRect: CGRect(x: 103, y: 103, width: 818, height: 818), xRadius: 187, yRadius: 187)
    rim.lineWidth = 5; c(0x8A6A45, 0.18).setStroke(); rim.stroke()

    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

for s in [16, 32, 128, 256, 512] {
    try! draw(s).write(to: URL(fileURLWithPath: "\(dir)/icon_\(s)x\(s).png"))
    try! draw(s * 2).write(to: URL(fileURLWithPath: "\(dir)/icon_\(s)x\(s)@2x.png"))
}
