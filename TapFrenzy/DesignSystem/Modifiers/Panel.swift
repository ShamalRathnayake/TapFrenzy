//
//  Panel.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-06.
//

import SwiftUI

struct Panel: ViewModifier {
    var radius: CGFloat = 24

    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: radius)

        content
            .background(Color.panelFill, in: shape)
            .overlay(shape.stroke(Color.panelStroke, lineWidth: 2))
    }
}

extension View {
    func panel(radius: CGFloat = 24) -> some View {
        modifier(Panel(radius: radius))
    }
}
