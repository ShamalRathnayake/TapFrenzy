//
//  LightItUpView.swift
//  TapFrenzy
//
//  Created by Shamal Rathnayake on 2026-12-04.
//

import Combine
import SwiftUI

struct LightItUpView: View {

    enum GamePhase {
        case idle, playing, over
    }

    enum Level: Int {
        case one = 1, two, three

        var cardCount: Int {
            if self == .one { return 3 }
            if self == .two { return 4 }
            return 6
        }

        var columnCount: Int {
            if self == .two { return 2 }
            return 3
        }

        var litWindow: Double {
            if self == .one { return 1.2 }
            if self == .two { return 0.9 }
            return 0.7
        }

        var lightGap: ClosedRange<Double> {
            if self == .one { return 1.0...1.6 }
            if self == .two { return 0.8...1.3 }
            return 0.6...1.0
        }

        var color: Color {
            if self == .one { return Color.amber }
            if self == .two { return Color.sky }
            return Color.pink
        }

        static func forTime(_ time: Double, roundLength: Double) -> Level {
            let part = roundLength / 3
            if time < part { return .one }
            if time < part * 2 { return .two }
            return .three
        }
    }

    struct Card: Identifiable {
        let id: Int
        var isLit = false
        var litTimeLeft = 0.0
    }

    @State private var score = 0
    @AppStorage("lightBestScore") private var bestScore = 0
    @AppStorage("roundLength") private var roundLength = 30
    private var maxTime: Double { Double(roundLength) }
    private let roundOptions = [30, 60, 90]
    @State private var spentTime: Double = 0.0
    @State private var phase: GamePhase = .idle
    @State private var level: Level = .one
    @State private var lives = 3
    private var maxLives = 3
    @State private var cards: [Card] = LightItUpView.makeCards(count: 3)
    @State private var nextLightIn: Double = 0.0
    @State private var flashIndex: Int? = nil
    @State private var flashColor: Color = .clear
    @State private var showLevelUp = false

    private var progress: Double {
        guard maxTime > 0 else { return 0 }

        let timeLeft = maxTime - spentTime
        return min(max(timeLeft / maxTime, 0), 1)
    }

    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: 12),
            count: level.columnCount
        )
    }

    let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()

    static func makeCards(count: Int) -> [Card] {
        (0..<count).map { Card(id: $0) }
    }

    func cardColor(_ card: Card) -> Color {
        if flashIndex == card.id { return flashColor }
        if card.isLit { return level.color }
        return Color.tileOff
    }

    func flash(_ index: Int, color: Color) {
        withAnimation(.easeInOut(duration: 0.1)) {
            flashIndex = index
            flashColor = color
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            if flashIndex == index {
                withAnimation(.easeInOut(duration: 0.15)) {
                    flashIndex = nil
                }
            }
        }
    }

    func tapCard(_ index: Int) {
        guard phase != .over else { return }

        if phase == .idle {
            phase = .playing
            nextLightIn = 0.5
            return
        }

        if cards[index].isLit {
            cards[index].isLit = false
            score += 1
            flash(index, color: .green)
        } else {
            loseLife(index)
        }
    }

    func loseLife(_ index: Int) {
        lives -= 1
        flash(index, color: .red)
        if lives <= 0 {
            gameOver()
        }
    }

    func lightRandomCard() {
        guard !cards.contains(where: { $0.isLit }) else { return }

        let darkCards = cards.indices.filter { !cards[$0].isLit }
        guard let index = darkCards.randomElement() else { return }

        cards[index].isLit = true
        cards[index].litTimeLeft = level.litWindow
    }

    func updateLitCards() {
        for index in cards.indices where cards[index].isLit {
            cards[index].litTimeLeft -= 0.1

            if cards[index].litTimeLeft <= 0.001 {
                cards[index].isLit = false
                loseLife(index)
            }
        }
    }

    func updateLevel() {
        let newLevel = Level.forTime(spentTime, roundLength: maxTime)
        guard newLevel != level else { return }

        withAnimation(.easeInOut) {
            level = newLevel
            cards = LightItUpView.makeCards(count: newLevel.cardCount)
        }
        nextLightIn = 0.6

        withAnimation(.spring(duration: 0.3)) {
            showLevelUp = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
            withAnimation(.easeOut(duration: 0.3)) {
                showLevelUp = false
            }
        }
    }

    func gameOver() {
        guard phase == .playing else { return }
        phase = .over
        if score > bestScore {
            bestScore = score
        }
    }

    func reset() {
        phase = .idle
        score = 0
        spentTime = 0
        level = .one
        lives = maxLives
        cards = LightItUpView.makeCards(count: Level.one.cardCount)
        nextLightIn = 0
        flashIndex = nil
        showLevelUp = false
    }

    func statBlock(
        title: String,
        value: String,
        color: Color,
        alignment: HorizontalAlignment
    ) -> some View {
        VStack(alignment: alignment, spacing: 4) {
            Text(title).font(.system(size: 12, weight: .medium, design: .monospaced))
                .foregroundStyle(Color.grayText)
            Text(value).font(
                .system(size: 32, weight: .heavy)
            ).foregroundStyle(color)
        }
    }

    var body: some View {
        ZStack {
            VStack(alignment: .center, spacing: 24) {
                HStack(alignment: .center) {
                    Text("Light It Up")
                        .font(.system(size: 36, weight: .bold))

                    Spacer()

                    HStack(alignment: .center) {
                        Text("Best").font(.system(size: 18, weight: .medium))
                            .foregroundStyle(Color.grayText)
                        Text("\(bestScore)").font(
                            .system(size: 20, weight: .bold)
                        ).foregroundStyle(Color.amber)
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

                VStack(alignment: .leading, spacing: 16) {
                    HStack(alignment: .center) {
                        statBlock(
                            title: "SCORE",
                            value: "\(score)",
                            color: .white,
                            alignment: .leading
                        )

                        Spacer()

                        statBlock(
                            title: "LEVEL",
                            value: "\(level.rawValue)",
                            color: level.color,
                            alignment: .center
                        )

                        Spacer()

                        statBlock(
                            title: "LIVES",
                            value: "\(lives)",
                            color: lives == 1 ? .red : .white,
                            alignment: .trailing
                        )
                    }

                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(Color.tileOff)
                            Capsule().fill(level.color).frame(
                                width: max(0, ceil(geo.size.width * progress))
                            )
                        }
                    }
                    .frame(height: 10)
                    .animation(.linear(duration: 0.1), value: progress)

                    Text("\(Int(ceil(maxTime - spentTime))) seconds")
                        .font(.system(.body, design: .monospaced)).foregroundColor(
                            .gray
                        ).frame(maxWidth: .infinity)

                }.frame(maxWidth: .infinity).padding(25).background(
                    RoundedRectangle(cornerRadius: 25).fill(Color.card)
                ).overlay(
                    RoundedRectangle(cornerRadius: 25).stroke(
                        Color.border,
                        lineWidth: 3
                    )
                )

                HStack(spacing: 6) {
                    ForEach(roundOptions, id: \.self) { seconds in
                        Button {
                            roundLength = seconds
                        } label: {
                            Text("\(seconds)s").font(
                                .system(size: 16, weight: .bold)
                            )
                            .foregroundStyle(
                                roundLength == seconds ? Color.black : Color.grayText
                            )
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(
                                Capsule().fill(
                                    roundLength == seconds ? Color.amber : Color.clear
                                )
                            )
                            .contentShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }.padding(6)
                    .background(
                        Capsule().fill(Color.card)
                    )
                    .overlay(
                        Capsule()
                            .stroke(
                                Color.border,
                                lineWidth: 3
                            )
                    )
                    .disabled(phase != .idle)
                    .opacity(phase == .idle ? 1 : 0.4)
                    .animation(.easeInOut(duration: 0.2), value: roundLength)

                Spacer()

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(cards) { card in
                        Button {
                            tapCard(card.id)
                        } label: {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(cardColor(card))
                                .frame(height: 96)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20).stroke(
                                        Color.border,
                                        lineWidth: 3
                                    )
                                )
                                .scaleEffect(card.isLit ? 1.08 : 1)
                                .animation(
                                    .easeInOut(duration: 0.15),
                                    value: card.isLit
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }

                Text(
                    phase == .playing
                        ? "tap the lit card"
                        : "tap any card to start"
                ).font(.system(.body, design: .monospaced)).foregroundColor(
                    .gray
                )

                Spacer()

            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .padding()
            .background(Color.bgColor)
            .foregroundColor(.white)

            if showLevelUp {
                Text("Level \(level.rawValue)!")
                    .font(.system(size: 44, weight: .heavy))
                    .foregroundStyle(Color.black)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 18)
                    .background(Capsule().fill(level.color))
                    .transition(.scale.combined(with: .opacity))
                    .allowsHitTesting(false)
            }

            if phase == .over {
                gameOverView
            }
        }
        .onReceive(timer) { _ in
            guard phase == .playing else { return }
            spentTime += 0.1
            updateLevel()
            updateLitCards()
            guard phase == .playing else { return }

            nextLightIn -= 0.1
            if nextLightIn <= 0 {
                lightRandomCard()
                nextLightIn = Double.random(in: level.lightGap)
            }

            if spentTime >= maxTime {
                gameOver()
            }
        }
    }

    var gameOverView: some View {
        ZStack(alignment: .center) {

            VStack(alignment: .center, spacing: 20) {

                Text("Round over")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Text("YOUR SCORE")
                    .font(.caption)
                    .foregroundColor(.gray)

                Text("\(score)")
                    .font(.system(size: 72, weight: .black))
                    .foregroundColor(Color.amber)
                
                Spacer().frame(height: 2)

                HStack {
                    Text("Best").foregroundColor(.gray)
                    Spacer()
                    Text("\(bestScore)").font(.system(size: 18, weight: .bold)).foregroundColor(.white)
                }
                .font(.system(.title3, design: .monospaced))
                .frame(maxWidth: .infinity)
                .padding(15)
                .background(RoundedRectangle(cornerRadius: 24).fill(Color.bgColor))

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
                        .background(Capsule().fill(Color.amber))
                }

            }
            .padding()
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .background(RoundedRectangle(cornerRadius: 24).fill(Color.card))
            .overlay(RoundedRectangle(cornerRadius: 24).stroke(Color.border, lineWidth: 3))
            .padding(.horizontal, 24)
            
        }.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .background(Color.bgColor)
            .foregroundColor(.white)
    }
}

#Preview {
    LightItUpView()
}
