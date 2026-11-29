//
//  ContentView.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-11-15.
//

public import Combine
import SwiftUI

struct ContentView: View {

    @State private var score = 0
    @AppStorage("bestScore") private var bestScore = 0
    @State private var maxTime: Double = 10.0
    @State private var spentTime: Double = 0.0
    @State private var isPlaying: Bool = false
    @State private var isGameOver: Bool = false
    @State private var lastTappedTime: Date? = nil
    @State private var combo: Int = 0
    private var progress: Double {
        guard maxTime > 0 else { return 0 }

        let timeLeft = maxTime - spentTime
        return min(max(timeLeft / maxTime, 0), 1)
    }

    private var barColor: Color {
        if !isPlaying { return Color.green }
        if progress > 0.6 { return Color.green }
        if progress > 0.3 { return Color.yellow }
        return Color.red
    }

    let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()

    func tap() {
        guard !isGameOver else { return }
        if !isPlaying { isPlaying = true }

        let now = Date()
        let gap = now.timeIntervalSince(lastTappedTime ?? now)

        if gap < 0.175 {
            combo += 1
            score += 1 * combo
        } else {
            score += 1
            combo = 0
        }

        lastTappedTime = now
    }

    func gameOver() {
        guard isPlaying else { return }
        isPlaying = false
        isGameOver = true
        if score > bestScore {
            bestScore = Int(score)
        }
    }

    func reset() {
        isGameOver = false
        isPlaying = false
        score = 0
        spentTime = 0
    }

    var body: some View {
        ZStack {
            VStack(alignment: .center, spacing: 24) {
                Text("Tap Frenzy")
                    .font(.system(size: 36, weight: .bold))

                Spacer()

                Text("score").foregroundStyle(.gray)
                Text("\(score)")
                    .font(.system(size: 68, weight: .bold))
                    .foregroundStyle(.green)

                Text(combo > 0 ? "Combo X \(combo)" : "")
                    .font(.system(size: 25, weight: .bold))
                    .foregroundStyle(.purple)

                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.9))
                        Capsule().fill(barColor.opacity(1)).frame(
                            width: max(0, ceil(geo.size.width * progress))
                        )
                    }
                }
                .frame(height: 10)
                .padding(.horizontal, 30)
                .animation(.linear(duration: 0.1), value: progress)

                Text(
                    isPlaying
                        ? "\(Int(ceil(maxTime - spentTime)))s left"
                        : "tap to start"
                ).font(.system(.body, design: .monospaced)).foregroundColor(
                    .gray
                )

                Spacer()

                Button {
                    tap()
                } label: {
                    Text("TAP").padding(75).background(.green).clipShape(
                        Circle()
                    )
                    .font(.system(size: 36, weight: .bold)).foregroundStyle(
                        .black
                    )
                }

                Spacer()

            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding()
            .background(.black)
            .foregroundColor(.white)

            if isGameOver {
                gameOverView
            }
        }
        .onReceive(timer) { _ in
            guard isPlaying else { return }
            spentTime += 0.1
            if spentTime >= maxTime {
                gameOver()
            }
        }
    }

    var gameOverView: some View {
        ZStack(alignment: .center) {

            VStack(spacing: 20, ) {

                Spacer()

                Text("Time's up")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("YOUR SCORE")
                    .font(.caption)
                    .foregroundColor(.gray)

                Text("\(score)")
                    .font(.system(size: 72, weight: .black))
                    .foregroundColor(.green)

                HStack {
                    Text("Best:").foregroundColor(.gray)
                    Text("\(bestScore)").foregroundColor(.yellow)
                }
                .font(.system(.title3, design: .monospaced))

                Button {
                    reset()
                } label: {
                    Text("Play Again")
                        .font(.title3.bold())
                        .foregroundColor(.black)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 16)
                        .background(Capsule().fill(.green))
                }

                Spacer()
            }
        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding()
            .background(.black)
            .foregroundColor(.white)
    }
}

#Preview {
    ContentView()
}
