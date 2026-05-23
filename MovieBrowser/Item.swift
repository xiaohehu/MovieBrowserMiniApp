//
//  Item.swift
//  MovieBrowser
//
//  Created by Xiaohe Hu on 5/23/26.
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
