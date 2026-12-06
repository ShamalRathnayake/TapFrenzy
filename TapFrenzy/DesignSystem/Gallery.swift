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
                Text("Game colours")
                    .foregroundStyle(Color.lilac)

                HStack {
                    ForEach(GameColor.allCases, id: \.self) { color in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(LinearGradient(colors: [color.top, color.bottom],
                                                 startPoint: .top, endPoint: .bottom))
                            .frame(width: 44, height: 44)
                    }
                }
            }
            .padding(24)
        }.frame(maxWidth: .infinity)
        .background(LinearGradient(colors: [.bgTop, .bgBottom],
                                   startPoint: .top, endPoint: .bottom))
    }
}

#Preview {
    GalleryView()
}
