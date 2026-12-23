//
//  StretchableProgressIndicator.swift
//  HexFiend_2
//
//  Copyright 2010 ridiculous_fish. All rights reserved.
//

import AppKit

/// A non-animating progress bar drawn with a gradient, that stretches to fill its bounds.
@objc(StretchableProgressIndicator)
final class StretchableProgressIndicator: NSProgressIndicator {
    private static let edgeWidth: CGFloat = 1

    private let gradient: NSGradient = {
        func norm(_ x: UInt8) -> CGFloat { CGFloat(x) / 255 }
        // Aqua gradient
        let light = NSColor(calibratedRed: norm(163), green: norm(207), blue: norm(246), alpha: 1)
        let dark = NSColor(calibratedRed: norm(119), green: norm(196), blue: norm(248), alpha: 1)
        return NSGradient(colors: [light, dark, light])!
    }()

    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    private func commonInit() {
        identifier = NSUserInterfaceItemIdentifier("progressIndicator")
        // We always have a value in [0, 1]
        maxValue = 1
    }

    override var isFlipped: Bool { true }

    override func draw(_ dirtyRect: NSRect) {
        let bounds = self.bounds

        var rectToFill = bounds
        rectToFill.size.width *= doubleValue
        var baseRectToFill = convertToBacking(rectToFill)
        baseRectToFill.size.width = baseRectToFill.size.width.rounded()
        rectToFill = convertFromBacking(baseRectToFill)

        NSBezierPath.clip(rectToFill)

        gradient.draw(from: NSPoint(x: bounds.minX, y: bounds.minY),
                      to: NSPoint(x: bounds.minX, y: bounds.maxY),
                      options: [])

        // Draw dark top line
        let edgeRect = NSRect(x: bounds.minX, y: 0, width: bounds.width, height: 1)
        NSColor(calibratedWhite: 0.5, alpha: 0.5).set()
        edgeRect.fill(using: .sourceOver)

        // Draw right edge line
        NSColor(calibratedRed: 0, green: 0, blue: 1, alpha: 0.15).set()
        let edgeWidth = Self.edgeWidth
        let baseRightEdge = NSRect(x: (baseRectToFill.maxX - edgeWidth).rounded(.up),
                                   y: baseRectToFill.minY,
                                   width: edgeWidth,
                                   height: baseRectToFill.height)
        convertFromBacking(baseRightEdge).fill(using: .sourceOver)
    }

    override var doubleValue: Double {
        get { super.doubleValue }
        set {
            // Mark us as needing display in the rect that changed
            let currentValue = super.doubleValue
            let edgeWidth = Self.edgeWidth
            var redisplayRect = bounds
            redisplayRect.origin.x = min(newValue, currentValue) * bounds.width - edgeWidth - 1
            redisplayRect.size.width *= abs(newValue - currentValue) + edgeWidth + 1
            setNeedsDisplay(redisplayRect)
            super.doubleValue = newValue
        }
    }

    // Override these to do nothing, since we don't animate
    override func startAnimation(_ sender: Any?) {}
    override func stopAnimation(_ sender: Any?) {}
}
