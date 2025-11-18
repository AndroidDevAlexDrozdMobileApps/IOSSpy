//
//  StartView.swift
//  spy
//
//  Created by Alex on 18.11.25.
//

import Foundation
import SwiftUI

struct StartView: View {
    @State private var playerCount = 3
    @StateObject private var game = SpyGame()

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Stepper("Number of players: \(playerCount)", value: $playerCount, in: 2...12)
                    .padding()

                NavigationLink(destination: PlayerView().environmentObject(game)) {
                    Text("Start Game")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .simultaneousGesture(TapGesture().onEnded {
                    game.startGame(playerCount: playerCount)
                })

                Spacer()
            }
            .padding()
            .navigationTitle("Spy Game")
        }
    }
}
