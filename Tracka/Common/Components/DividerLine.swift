//
//  DividerLine.swift
//  Tracka
//

import SwiftUI

/// A horizontal line along the top edge, from `startX` to the right edge.
/// On iOS it runs to the screen's width, as before. `UIScreen` doesn't exist
/// on macOS and is unavailable on visionOS, so there it runs to the view's width.
struct DividerLine: Shape {
    var startX: CGFloat = 0

    func path(in rect: CGRect) -> Path {
        #if os(iOS)
        let endX = UIScreen.main.bounds.width
        #else
        let endX = rect.maxX
        #endif
        var path = Path()
        path.move(to: CGPoint(x: startX, y: 0))
        path.addLine(to: CGPoint(x: endX, y: 0))
        return path
    }
}
