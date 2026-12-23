//
//  DataInspectorPlusMinusButtonCell.swift
//  HexFiend_2
//
//  Copyright © 2019 ridiculous_fish. All rights reserved.
//

import Cocoa

/// Button cell for the data inspector's +/- buttons that draws its own glyph instead of the title.
@objc(DataInspectorPlusMinusButtonCell)
final class DataInspectorPlusMinusButtonCell: NSButtonCell {
    required init(coder: NSCoder) {
        super.init(coder: coder)
        bezelStyle = .roundRect
    }

    private func drawDataInspectorTitle(withFrame cellFrame: NSRect) {
        let isPlus = title == "+"
        let thickness: CGFloat = 2
        let size: CGFloat = 8
        let horizontalBarRect = NSRect(
            x: cellFrame.origin.x + ((cellFrame.size.width - size) / 2).rounded(.down),
            y: cellFrame.origin.y + ((cellFrame.size.height - thickness) / 2).rounded(.down),
            width: size, height: thickness)
        let verticalBarRect = NSRect(
            x: cellFrame.origin.x + ((cellFrame.size.width - thickness) / 2).rounded(.down),
            y: cellFrame.origin.y + ((cellFrame.size.height - size) / 2).rounded(.down),
            width: thickness, height: size)
        NSColor(calibratedWhite: 0.45, alpha: 1).setFill()
        NSBezierPath.fill(horizontalBarRect)
        if isPlus {
            NSBezierPath.fill(verticalBarRect)
        }
    }

    override func drawTitle(_ title: NSAttributedString, withFrame frame: NSRect, in controlView: NSView) -> NSRect {
        // Defeat title drawing by doing nothing
        .zero
    }

    override func draw(withFrame cellFrame: NSRect, in controlView: NSView) {
        super.draw(withFrame: cellFrame, in: controlView)
        drawDataInspectorTitle(withFrame: cellFrame)
    }
}
