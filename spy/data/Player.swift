//
//  Player.swift
//  spy
//
//  Created by Alex on 18.11.25.
//

import Foundation


struct Player: Identifiable {
    let id = UUID()
    let number: Int
    var word: String
    var isSpy: Bool
}
