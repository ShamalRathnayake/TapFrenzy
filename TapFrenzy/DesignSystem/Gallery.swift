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
