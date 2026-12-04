import AppKit

/// Template artwork is drawn at its final point size, with Retina representations.
@MainActor
enum PawIcon {
    // Trim menu-bar padding so the wordmark can align the visible paw to the x-height.
    static let wordmark: NSImage = {
        let image = NSImage(size: NSSize(width: 14, height: 12.8), flipped: false) { rect in
            frames[0].draw(in: rect, from: NSRect(x: 2, y: 2.8, width: 14, height: 12.8),
                operation: .sourceOver, fraction: 1)
            return true
        }
        image.isTemplate = true
        return image
    }()

    static let frames = (0...24).map { image(squeeze: CGFloat($0) / 24) }

    static func image(squeeze s: CGFloat) -> NSImage {
        let image = NSImage(size: NSSize(width: 18, height: 18))
        for scale in [1, 2, 3] {
            let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 18 * scale,
                pixelsHigh: 18 * scale, bitsPerSample: 8, samplesPerPixel: 4,
                hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB,
                bytesPerRow: 0, bitsPerPixel: 0)!
            rep.size = image.size
            NSGraphicsContext.saveGraphicsState()
            NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
            let inset = NSAffineTransform()
            inset.translateX(by: 9, yBy: 9)
            inset.scale(by: 0.86)
            inset.translateX(by: -9, yBy: -9)
            inset.concat()
            NSColor.black.setFill()
            // Feline metacarpal pad: two upper lobes and three rounded basal lobes.
            let pad = NSBezierPath()
            pad.move(to: NSPoint(x: 9, y: 8.7))
            pad.curve(to: NSPoint(x: 5.9, y: 8.4), controlPoint1: NSPoint(x: 8, y: 10.2), controlPoint2: NSPoint(x: 6.8, y: 10.2))
            pad.curve(to: NSPoint(x: 3.9, y: 4.8), controlPoint1: NSPoint(x: 5.1, y: 7), controlPoint2: NSPoint(x: 3.7, y: 6.1))
            pad.curve(to: NSPoint(x: 6.9, y: 3.2), controlPoint1: NSPoint(x: 3.6, y: 2.8), controlPoint2: NSPoint(x: 5.6, y: 2.4))
            pad.curve(to: NSPoint(x: 11.1, y: 3.2), controlPoint1: NSPoint(x: 7.9, y: 1.7), controlPoint2: NSPoint(x: 10.1, y: 1.7))
            pad.curve(to: NSPoint(x: 14.1, y: 4.8), controlPoint1: NSPoint(x: 12.4, y: 2.4), controlPoint2: NSPoint(x: 14.4, y: 2.8))
            pad.curve(to: NSPoint(x: 12.1, y: 8.4), controlPoint1: NSPoint(x: 14.3, y: 6.1), controlPoint2: NSPoint(x: 12.9, y: 7))
            pad.curve(to: NSPoint(x: 9, y: 8.7), controlPoint1: NSPoint(x: 11.2, y: 10.2), controlPoint2: NSPoint(x: 10, y: 10.2))
            pad.close(); pad.fill()
            // Short, softly oval toes; the leading middle toe gives a feline asymmetry.
            for (x, y, angle) in [(3.0, 10.9, 28.0), (6.7, 14.0, 12.0), (10.8, 14.4, -8.0), (14.6, 11.6, -26.0)] {
                NSGraphicsContext.saveGraphicsState()
                let toe = NSAffineTransform()
                toe.translateX(by: CGFloat(x) + (9 - CGFloat(x)) * s * 0.24,
                    yBy: CGFloat(y) - s * 2.4)
                toe.rotate(byDegrees: CGFloat(angle) * (1 - s * 0.65)); toe.concat()
                NSBezierPath(ovalIn: NSRect(x: -1.7, y: -1.95 + s * 0.35,
                    width: 3.4, height: 3.9 - s * 0.7)).fill()
                NSGraphicsContext.restoreGraphicsState()
            }
            NSGraphicsContext.restoreGraphicsState()
            image.addRepresentation(rep)
        }
        image.isTemplate = true
        image.accessibilityDescription = "Grrab"
        return image
    }
}
