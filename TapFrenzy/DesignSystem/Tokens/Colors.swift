//
//  Colors.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-06.
//

import SwiftUI

extension Color {
    init (_ r: Double, _ g: Double, _ b: Double, opacity: Double = 1 ){
        self.init(red: r / 255, green: g / 255, blue: b / 255, opacity: opacity)
    }
    
    static let bgTop = Color(74, 34, 184)
    static let bgBottom = Color(27, 14, 85)
    static let panelFill = Color(11, 6, 40, opacity: 0.45)
    static let panelStroke = Color.white.opacity(0.12)
    static let lilac = Color(201, 190, 255)
    static let gold = Color(255, 225, 90)
    static let titleOutline = Color(90, 30, 0)
    
    
    
}

enum GameColor: CaseIterable {
    case green, yellow, pink, blue, orange, purple

    var top: Color {
        switch self {
        case .green: Color(91, 227, 122)
        case .yellow: Color(255, 225, 90)
        case .pink: Color(255, 111, 165)
        case .blue: Color(85, 199, 255)
        case .orange: Color(255, 190, 80)
        case .purple: Color(150, 100, 255)
        }
    }

    var bottom: Color {
        switch self {
        case .green: Color(47, 191, 78)
        case .yellow: Color(255, 184, 0)
        case .pink: Color(255, 45, 111)
        case .blue: Color(46, 107, 255)
        case .orange: Color(255, 120, 30)
        case .purple: Color(96, 52, 214)
        }
    }

    var lip: Color {
        switch self {
        case .green: Color(28, 138, 51)
        case .yellow: Color(179, 107, 0)
        case .pink: Color(138, 14, 64)
        case .blue: Color(26, 63, 184)
        case .orange: Color(170, 60, 0)
        case .purple: Color(50, 20, 130)
        }
    }
}
