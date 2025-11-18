//
//  SpyGame.swift
//  spy
//
//  Created by Alex on 18.11.25.
//

import Foundation

class SpyGame: ObservableObject {
    @Published var players: [Player] = []
    @Published var currentIndex: Int = 0
    @Published var gameStarted = false

    let words = ["Word1", "Word2", "Word3", "Word4"]

    func startGame(playerCount: Int) {
        guard playerCount > 1 else { return }
        players = []
        currentIndex = 0

        let word = words.randomElement() ?? "Word1"

        let spyIndex = Int.random(in: 0..<playerCount)

        for i in 0..<playerCount {
            let isSpy = i == spyIndex
            players.append(Player(number: i + 1, word: isSpy ? "Spy" : word, isSpy: isSpy))
        }

        gameStarted = true
    }

    func nextPlayer() {
        if (currentIndex >= players.count){
            gameStarted = false
        }
        
        currentIndex += 1
    }

    func currentPlayer() -> Player? {
        guard currentIndex < players.count else { return nil }
        return players[currentIndex]
    }
}
