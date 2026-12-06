//
//  Glossy.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-06.
//

import SwiftUI

struct Glossy: ViewModifier {
    let color: GameColor
    var radius: CGFloat = 20
    var pressed = false

    func body(content: Content) -> some View {

        let shape = RoundedRectangle(cornerRadius: radius)

        content.background(
            shape.fill(
                LinearGradient(
                    colors: [color.top, color.bottom],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .shadow(
                    .inner(
                        color: .white.opacity(0.45),
                        radius: 0,
                        y: 3
                    )
                )
            )
        )
        .overlay(shape.stroke(.white, lineWidth: 2))
        .background(shape.fill(color.lip).offset(y: pressed ? 2 : 6))
        .shadow(color: .black.opacity(0.25), radius: 12, y: 10)
        .offset(y: pressed ? 4 : 0)

    }

}

extension View {
    func glossy(_ color: GameColor,  radius: CGFloat = 20,  pressed: Bool = false) -> some View {
        modifier(Glossy(color: color, radius: radius, pressed: pressed))
    }
}
