//
//  ProductListView.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import SwiftUI
import SwiftData

struct ProductListView: View {
    @StateObject var cart = CartViewModel(cartItems: [])
    @Environment(\.modelContext) var modelContext
    @Query(sort: [SortDescriptor(\Product.name, comparator: .localizedStandard)]) var items: [Product]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150))], spacing: 20) {
                    ForEach(items) { item in
                        ProductCardView(product: item, cart: cart)
                            .transition(.scale)
                    }
                }
                .padding()
            }
            .navigationTitle("Snacks Shooping UI")
            .toolbar {
                NavigationLink(destination: CardView(cart: cart)) {
                    ZStack {
                        Image(systemName: "cart.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                        
                        if cart.cartItems.count > 0 {
                            Text("\(cart.cartItems.count)")
                                .font(.caption2)
                                .bold()
                                .foregroundColor(.white)
                                .padding(5)
                                .background(Color.red)
                                .clipShape(Circle())
                                .offset(x: 10, y: -10)
                        }
                    }
                    .animation(.easeInOut, value: cart.cartItems.count)
                }
            }
        }
        .onAppear() {
            withAnimation(.easeIn(duration: 1.0)) {
                if items.isEmpty {
                    clearDatabase()
                    preloadProducts()
                }
            }
        }
    }
    
    func clearDatabase() {
        for item in items {
            modelContext.delete(item)
        }
    }
    
    func preloadProducts() {
        let sampleItems = [
            Product(name: "Chocolate", price: 2.99, image: "chocolate"),
            Product(name: "Coockies", price: 0.99, image: "cookies"),
            Product(name: "Energy drink", price: 1.22, image: "energy_drink"),
            Product(name: "Granola bar", price: 1.25, image: "granola"),
            Product(name: "Gummy", price: 0.50, image: "gummy"),
            Product(name: "Peanuts", price: 0.25, image: "peanuts"),
            Product(name: "Protein bar", price: 3.15, image: "protein_bar"),
        ]
        
        for item in sampleItems {
            if !items.contains(where: { $0.name == item.name }) {
                modelContext.insert(item)
            }
        }
    }
}

#Preview {
    ProductListView()
}
