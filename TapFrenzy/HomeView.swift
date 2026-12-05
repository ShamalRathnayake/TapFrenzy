//
//  HomeView.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-01.
//

import SwiftUI

struct HomeView: View {

    @AppStorage("bestScore") private var bestScore = 0
    @AppStorage("lightBestScore") private var lightBestScore = 0
    
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: 8),
        count: 3
    )
    private let litIndex = 4

    var body: some View {
        NavigationStack {
            VStack(alignment: .center, spacing: 12) {

                HStack(alignment: .center) {

                    Text("Tap Frenzy Arcade").font(
                        .system(size: 24, weight: .heavy)
                    )

                    Spacer()

                    HStack(alignment: .center) {
                        Text("Modes 2").font(.system(size: 18, weight: .medium))
                            .foregroundStyle(Color.grayText)

                    }.padding(10)
                        .background(
                            RoundedRectangle(cornerRadius: 25).fill(Color.card)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(
                                    Color.border,
                                    lineWidth: 3
                                )
                        )
                }

                Spacer()
                NavigationLink {
                    TapFrenzyView()
                } label: {
                    VStack(alignment: .center, spacing: 12) {

                        HStack(alignment: .center) {

                            HStack(alignment: .center) {
                                Text("MODE 1").font(
                                    .system(size: 18, weight: .bold)
                                )
                                .foregroundStyle(Color.black)

                            }.padding(10)
                                .background(
                                    RoundedRectangle(cornerRadius: 25).fill(
                                        Color.lime
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(
                                            Color.border,
                                            lineWidth: 3
                                        )
                                )

                            Spacer()

                            HStack(alignment: .center) {
                                Text("Best").font(
                                    .system(size: 16, weight: .medium)
                                )
                                .foregroundStyle(Color.grayText)
                                Text("\(bestScore)").font(
                                    .system(size: 18, weight: .bold)
                                ).foregroundStyle(Color.lime)
                            }
                            //                        .padding(10)
                            //                            .background(
                            //                                RoundedRectangle(cornerRadius: 25).fill(
                            //                                    Color.card
                            //                                )
                            //                            )
                            //                            .overlay(
                            //                                RoundedRectangle(cornerRadius: 25)
                            //                                    .stroke(
                            //                                        Color.border,
                            //                                        lineWidth: 3
                            //                                    )
                            //                            )

                        }
                        Spacer().frame(height: 25)

                        ZStack {
                            Circle()
                                .stroke(Color.lime.opacity(0.15), lineWidth: 1)
                                .frame(width: 132, height: 132)
                            Circle()
                                .stroke(Color.lime.opacity(0.3), lineWidth: 1)
                                .frame(width: 100, height: 100)
                            Circle()
                                .fill(Color.lime)
                                .frame(width: 76, height: 76)
                            Text("TAP")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(.black)
                        }
                        Spacer().frame(height: 25)

                        HStack(alignment: .bottom) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Tap Frenzy")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundStyle(.white)
                                Text("10 seconds. Tap fast, chain combos.")
                                    .font(.system(size: 14))
                                    .foregroundStyle(Color.grayText)
                            }

                            Spacer()

                            Image(systemName: "play.fill")
                                .font(.system(size: 18))
                                .foregroundStyle(.black)
                                .frame(width: 48, height: 48)
                                .background(Circle().fill(Color.lime))
                        }
                    }.padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 25).fill(Color.card)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(
                                    Color.border,
                                    lineWidth: 3
                                )
                        )
                }
                .buttonStyle(.plain)

                Spacer()
                NavigationLink {
                    Text("Light It Up coming soon")
                        .foregroundStyle(Color.grayText)
                } label: {
                    VStack(alignment: .center, spacing: 12) {

                        HStack(alignment: .center) {

                            HStack(alignment: .center) {
                                Text("MODE 2").font(
                                    .system(size: 18, weight: .bold)
                                )
                                .foregroundStyle(Color.black)

                            }.padding(10)
                                .background(
                                    RoundedRectangle(cornerRadius: 25).fill(
                                        Color.amber
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 25)
                                        .stroke(
                                            Color.border,
                                            lineWidth: 3
                                        )
                                )

                            Spacer()

                            HStack(alignment: .center) {
                                Text("Best").font(
                                    .system(size: 16, weight: .medium)
                                )
                                .foregroundStyle(Color.grayText)
                                Text("\(lightBestScore)").font(
                                    .system(size: 18, weight: .bold)
                                ).foregroundStyle(Color.amber)
                            }

                        }
                        Spacer().frame(height: 25)

                        ZStack {
                            
                            
                            LazyVGrid(columns: columns, spacing: 8) {
                                        ForEach(0..<6, id: \.self) { i in
                                            RoundedRectangle(cornerRadius: 10)
                                                .fill(i == litIndex ? Color.amber : Color.tileOff)
                                                .frame(height: 38)
                                                .scaleEffect(i == litIndex ? 1.08 : 1)
                                        }
                                    }
                                    .frame(width: 132)
                        }
                        Spacer().frame(height: 25)

                        HStack(alignment: .bottom) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Light It Up")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundStyle(.white)
                                Text("Hit the lit card before it fades.")
                                    .font(.system(size: 14))
                                    .foregroundStyle(Color.grayText)
                            }

                            Spacer()

                            Image(systemName: "play.fill")
                                .font(.system(size: 18))
                                .foregroundStyle(.black)
                                .frame(width: 48, height: 48)
                                .background(Circle().fill(Color.amber))
                        }
                    }.padding(20)
                        .background(
                            RoundedRectangle(cornerRadius: 25).fill(Color.card)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(
                                    Color.border,
                                    lineWidth: 3
                                )
                        )
                }
                .buttonStyle(.plain)
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(25)
                .background(Color.bgColor)
                .foregroundStyle(Color.white)
        }
    }
}

#Preview {
    HomeView()
}
