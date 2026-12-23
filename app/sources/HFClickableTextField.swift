//
//  HFClickableTextField.swift
//  HexFiend_2
//
//  Copyright © 2020 ridiculous_fish. All rights reserved.
//

import Cocoa

/// A text field whose string value is a URL that opens when clicked.
@objc(HFClickableTextField)
final class HFClickableTextField: NSTextField {
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        textColor = .linkColor
    }

    override func viewDidMoveToWindow() {
        super.viewDidMoveToWindow()
        let gesture = NSClickGestureRecognizer(target: self, action: #selector(handleGesture))
        addGestureRecognizer(gesture)
    }

    @objc private func handleGesture() {
        guard let url = URL(string: stringValue), NSWorkspace.shared.open(url) else {
            NSLog("Failed to open %@", stringValue)
            return
        }
    }

    override func resetCursorRects() {
        addCursorRect(bounds, cursor: .pointingHand)
    }
}
