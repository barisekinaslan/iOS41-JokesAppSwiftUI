//
//  JokesData.swift
//  JokesAppSwiftUI
//
//  Created by Barış Ekin Aslan on 6.10.2025.
//

import Foundation

// MARK: - Welcome
nonisolated struct Welcome: Identifiable, Codable {
    let id = UUID()
    let type: String
    let value: [Value]
}

// MARK: - Value
nonisolated struct Value: Identifiable, Codable {
    let id: Int
    let joke: String
    let categories: [String]
}
