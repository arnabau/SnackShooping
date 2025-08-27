//
//  CartViewModel.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import Foundation
import SwiftUI
import SwiftData

class CartViewModel: ObservableObject {
    @Published var cartItems: [Product] = []
    
    init(cartItems: [Product] = []) {
        self.cartItems = cartItems
    }
    
    func addToCart(_ product: Product) {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0.3)) {
            cartItems.append(product)
        }
    }
    
    func clearCart() {
        withAnimation(.easeInOut(duration: 0.3)) {
            cartItems.removeAll()
        }
    }
    
    func removeFromCart(_ product: Product) {
        withAnimation(.easeInOut(duration: 0.3)) {
            cartItems.removeAll()
        }
    }
    
    var totalPrice: Double {
        cartItems.reduce(0) { $0 + $1.price }
    }
}
