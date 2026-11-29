//
//  ContentView.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-11-15.
//

public import Combine
import SwiftUI

struct ContentView: View {

    enum GamePhase {
        case idle, playing, over
    }

    enum RipplePhase: CaseIterable {
        case hidden, start, end

        var scale: CGFloat { self == .end ? 1.3 : 1 }
        var opacity: Double { self == .start ? 0.8 : 0 }
    }

    let bgColor = Color(red: 6 / 255, green: 7 / 255, blue: 11 / 255)
    let card = Color(red: 18 / 255, green: 20 / 255, blue: 27 / 255)
    let border = Color(red: 35 / 255, green: 38 / 255, blue: 47 / 255)
    let grayText = Color(red: 154 / 255, green: 160 / 255, blue: 176 / 255)
    let lime = Color(red: 198 / 255, green: 255 / 255, blue: 61 / 255)
    let amber = Color(red: 255 / 255, green: 181 / 255, blue: 71 / 255)

    @State private var score = 0
    @AppStorage("bestScore") private var bestScore = 0
    private var maxTime: Double = 10.0
    @State private var spentTime: Double = 0.0
    @State private var phase: GamePhase = .over
    @State private var lastTappedTime: Date? = nil
    @State private var combo: Int = 1
    @State private var tapCount = 0
    @State private var trickTimeLeft = 0
    @State private var trickCount = 0
    private var maxTricks = 5

    private var isTrickActive: Bool { trickTimeLeft > 0 }

    private var progress: Double {
        guard maxTime > 0 else { return 0 }

        let timeLeft = maxTime - spentTime
        return min(max(timeLeft / maxTime, 0), 1)
    }

    private var barColor: Color {
        if phase != .playing { return lime }
        if progress > 0.8 { return .green }
        if progress > 0.6 { return lime }
        if progress > 0.3 { return amber }
        return Color.red
    }

    let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()

    func resetCombo(isTap: Bool) {
        let now = Date()
        let gap = now.timeIntervalSince(lastTappedTime ?? now)

        if isTap {
            if isTrickActive && score > 0 {
                combo = 0
                score -= 1
            } else if gap < 0.3 {
                combo += 1
                score += 1 * combo
            } else {
                score += 1
                combo = 0
            }
        } else {
            if gap > 0.3 {
                combo = 0
            }
        }

    }

    func tap() {
        guard phase != .over else { return }
        if phase != .playing { phase = .playing }

        resetCombo(isTap: true)
        let now = Date()
        lastTappedTime = now

        tapCount += 1
    }

    func gameOver() {
        guard phase == .playing else { return }
        phase = .over
        if score > bestScore {
            bestScore = Int(score)
        }
    }

    func reset() {
        phase = .idle
        score = 0
        spentTime = 0
        combo = 0
        lastTappedTime = nil
        trickCount = 0
        trickTimeLeft = 0
    }

    func processTricks() {
        if isTrickActive {
            trickTimeLeft -= 1
        } else if trickCount < maxTricks && Double.random(in: 0...1) < 0.2 {
            trickTimeLeft = 5
            trickCount += 1
        }
    }

    var body: some View {
        ZStack {
            VStack(alignment: .center, spacing: 24) {
                HStack(alignment: .center) {
                    Text("Tap Frenzy")
                        .font(.system(size: 36, weight: .bold))

                    Spacer()

                    HStack(alignment: .center) {
                        Text("Best").font(.system(size: 18, weight: .medium))
                            .foregroundStyle(grayText)
                        Text("\(bestScore)").font(
                            .system(size: 20, weight: .bold)
                        ).foregroundStyle(lime)
                    }.padding(10)
                        .background(
                            RoundedRectangle(cornerRadius: 25).fill(card)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 25).stroke(
                                border,
                                lineWidth: 3
                            )
                        )
                }

                Spacer()

                VStack(alignment: .leading, spacing: 12) {
                    HStack(alignment: .center) {

                        Text("score").foregroundStyle(grayText).font(
                            .system(size: 18)
                        )

                        Spacer()

                        (!isTrickActive
                            ? Text(
                                "Combo x\(Text("\(combo)" ).font(.system(size: 20, weight: .bold)))!"
                            )
                            : Text(
                                "Lost 1 point!"
                            )

                            ).font(
                                .system(size: 16, weight: .semibold)
                            ).padding(.vertical, 7).padding(.horizontal, 15)
                            .foregroundStyle(.black).background(
                                RoundedRectangle(cornerRadius: 25).fill(
                                    isTrickActive ? .red : lime
                                )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 25).stroke(
                                    border,
                                    lineWidth: 3
                                )
                            ).opacity(combo > 0 || isTrickActive ? 1 : 0)

                    }

                    Spacer()

                    Text("\(score)")
                        .font(.system(size: 80, weight: .heavy))
                        .foregroundStyle(.white).frame(
                            maxWidth: .infinity,
                            alignment: .center
                        )

                    Spacer()

                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(Color.white.opacity(0.9))
                            Capsule().fill(barColor.opacity(1)).frame(
                                width: max(0, ceil(geo.size.width * progress))
                            )
                        }
                    }
                    .frame(height: 10)
                    .padding(.vertical, 20)
                    .animation(.linear(duration: 0.1), value: progress)

                    Text(
                        phase == .playing
                            ? "\(Int(ceil(maxTime - spentTime)))s left"
                            : "tap to start"
                    ).font(.system(.body, design: .monospaced)).foregroundColor(
                        .gray
                    ).frame(
                        maxWidth: phase != .playing
                            ? .infinity : nil
                    )

                }.frame(maxWidth: .infinity, ).padding(25).background(
                    RoundedRectangle(cornerRadius: 25).fill(card)
                ).overlay(
                    RoundedRectangle(cornerRadius: 25).stroke(
                        border,
                        lineWidth: 3
                    )
                )

                Spacer()

                ZStack(alignment: .center) {

                    Circle()
                        .stroke(!isTrickActive ? lime : .red, lineWidth: 2)
                        .frame(width: 200, height: 200)
                        .phaseAnimator(RipplePhase.allCases, trigger: tapCount)
                    { content, phase in
                        content
                            .scaleEffect(phase.scale)
                            .opacity(phase.opacity)
                    } animation: { phase in
                        phase == .end
                            ? .easeOut(duration: 0.3) : .linear(duration: 0.01)
                    }

                    Button {
                        tap()
                    } label: {
                        Text("TAP").frame(width: 200, height: 200).background(
                            !isTrickActive ? lime : .red
                        )
                        .clipShape(
                            Circle()
                        )
                        .font(.system(size: 36, weight: .bold)).foregroundStyle(
                            !isTrickActive ? .black : .white
                        )
                    }
                }

                Spacer()

            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding()
            .background(bgColor)
            .foregroundColor(.white)

            if phase == .over {
                gameOverView
            }
        }
        .onReceive(timer) { _ in
            guard phase == .playing else { return }
            spentTime += 0.1
            resetCombo(isTap: false)
            processTricks()
            if spentTime >= maxTime {
                gameOver()
            }
        }
    }

    var gameOverView: some View {
        ZStack(alignment: .center) {

            VStack(alignment: .center, spacing: 20) {

                Text("Time's up")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("YOUR SCORE")
                    .font(.caption)
                    .foregroundColor(.gray)

                Text("\(score)")
                    .font(.system(size: 72, weight: .black))
                    .foregroundColor(lime)
                
                Spacer().frame(height: 2)

                HStack {
                    Text("Best").foregroundColor(.gray)
                    Spacer()
                    Text("\(bestScore)").font(.system(size: 18, weight: .bold)).foregroundColor(.white)
                }
                .font(.system(.title3, design: .monospaced))
                .frame(maxWidth: .infinity)
                .padding(15)
                .background(RoundedRectangle(cornerRadius: 24).fill(bgColor))

                Spacer().frame(height: 15)
                
                Button {
                    reset()
                } label: {
                    Text("Play Again")
                        .font(.title3.bold())
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 16)
                        .background(Capsule().fill(lime))
                }

            }
            .padding()
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .background(RoundedRectangle(cornerRadius: 24).fill(card))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(border, lineWidth: 3))
            .padding(.horizontal, 24)
            
        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .background(bgColor)
            .foregroundColor(.white)
    }
}

#Preview {
    ContentView()
}
