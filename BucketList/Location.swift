//
//  Location.swift
//  BucketList
//
//  Created by Дарья on 29.08.2025.
//

import Foundation

struct Location: Codable, Equatable, Identifiable {
    let id: UUID
    var name: String
    var description: String
    var latitude: Double
    var longitude: Double
}
