//
//  DataInspectorScrollView.swift
//  HexFiend_2
//
//  Copyright © 2019 ridiculous_fish. All rights reserved.
//

import Cocoa

/// Scroll view hosting the data inspector table, drawing a flat background and a top divider line.
@objc(DataInspectorScrollView)
final class DataInspectorScrollView: NSScrollView {
    private func drawDivider(clip clipRect: NSRect) {
        let separatorColor: NSColor = HFDarkModeEnabled() ? .separatorColor : .lightGray
        separatorColor.set()
        var lineRect = bounds
        lineRect.size.height = 1
        lineRect.intersection(clipRect).fill(using: .sourceOver)
    }

    override func draw(_ dirtyRect: NSRect) {
        let rect = bounds
        let white: CGFloat = HFDarkModeEnabled() ? 0.09 : 0.91
        NSColor(calibratedWhite: white, alpha: 1).set()
        rect.fill(using: .sourceOver)
        drawDivider(clip: rect)
    }
}
