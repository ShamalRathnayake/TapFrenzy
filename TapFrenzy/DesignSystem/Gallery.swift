//
//  Gallery.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-06.
//

import SwiftUI

struct GalleryView: View {
    var body: some View {
        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                Text("TAP FRENZY")
                    .font(.display(44))
                    .foregroundStyle(Color.gold)

                Text("Fredoka bold, semibold, medium")
                    .font(.ui(16, .bold))
                    .foregroundStyle(.white)

                Text("Game colours")
                    .foregroundStyle(Color.lilac)

                HStack {
                    ForEach(GameColor.allCases, id: \.self) { color in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(
                                LinearGradient(
                                    colors: [color.top, color.bottom],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 44, height: 44)
                    }
                }
                
                Text("Glossy")
                    .foregroundStyle(Color.lilac)

                HStack(spacing: 14) {
                    ForEach(GameColor.allCases, id: \.self) { color in
                        Text("A")
                            .font(.display(22))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .glossy(color, radius: 14)
                    }
                }

                Text("Panel")
                    .foregroundStyle(Color.lilac)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Daily missions")
                        .font(.display(18))
                        .foregroundStyle(.white)
                    Text("Reach a 15 combo")
                        .font(.ui(14))
                        .foregroundStyle(Color.lilac)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .panel()
            }
            .padding(24)
        }.frame(maxWidth: .infinity)
            .background(
                LinearGradient(
                    colors: [.bgTop, .bgBottom],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .onAppear {
                print("Printing Works!!!")
                for family in UIFont.familyNames
                where family.contains("Lilita") || family.contains("Fredoka") {
                    print(family, UIFont.fontNames(forFamilyName: family))
                }
            }
    }
}

#Preview {
    GalleryView()
}
