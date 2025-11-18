//
//  PlayerView.swift
//  spy
//
//  Created by Alex on 18.11.25.
//

import Foundation
import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var game: SpyGame
    @State private var showWord = false
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        if let player = game.currentPlayer() {
            VStack(spacing: 30) {
                Text("Player \(player.number)")
                    .font(.largeTitle)
                    .bold()

                Spacer()
                if showWord {
                    Text(player.word)
                        .font(.title)
                        .frame(width: 200, height: 200)
                        .padding(40)
                        .background(Color.white)
                        .cornerRadius(15)
                        .foregroundColor(player.isSpy ? Color.red : Color.green)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.black, lineWidth: 2))
                        .onTapGesture {
                            if showWord {
                                showWord = false
                                game.nextPlayer()
                            } else {
                                showWord = true
                            }
                        }
                } else {
                    Text("Tap Me")
                        .font(.title)
                        .frame(width: 200, height: 200)
                        .padding(40)
                        .background(Color.white)
                        .cornerRadius(15)
                        .foregroundColor(.black)
                        .overlay(
                            RoundedRectangle(cornerRadius: 15)
                                .stroke(Color.black, lineWidth: 2))
                        .onTapGesture {
                            if showWord {
                                showWord = false
                                game.nextPlayer()
                            } else {
                                showWord = true
                            }
                        }
                }
                Spacer()
            }
            .padding()
        } else {
            VStack(spacing: 20) {
                Text("All players have seen their words!")
                    .font(.title2)
                    .padding()

                Button("Restart Game"){
                    presentationMode.wrappedValue.dismiss()
                /*NavigationLink(destination: StartView()) {
                    Text("Restart Game")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)*/
                    
                }
                .padding()
            }
        }
    }
}
