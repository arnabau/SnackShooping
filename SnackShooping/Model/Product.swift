//
//  Product.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import Foundation
import SwiftUI
import SwiftData

@Model
class Product: Identifiable {
    var id = UUID()
    var name: String
    var price: Double
    var image: String

    init (id: UUID = UUID(), name: String, price: Double, image: String) {
        self.id = id
        self.name = name
        self.price = price
        self.image = image
    }
}

