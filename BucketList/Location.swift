//
//  Location.swift
//  BucketList
//
//  Created by Дарья on 29.08.2025.
//

import Foundation
import MapKit

struct Location: Codable, Equatable, Identifiable {
    let id: UUID
    var name: String
    var description: String
    var latitude: Double
    var longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    #if DEBUG
    static let example = Location(id: UUID(), name: "Hermitage Museum", description: "Over 3 million items, including treasures from the Romanovs’ private collection.", latitude: 59.9398, longitude: 30.3146)
    #endif
    
    static func ==(lhs: Location, rhs: Location) -> Bool {
        lhs.id == rhs.id
    }
}
