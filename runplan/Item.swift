//
//  Item.swift
//  runplan
//
//  Created by Seree Saengchan on 2/5/2569 BE.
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
