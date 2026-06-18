//
//  Item.swift
//  Ledgy
//
//  Created by Akshat Barjatya on 18/06/2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
