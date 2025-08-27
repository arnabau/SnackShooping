//
//  CardView.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import SwiftUI

struct CardView: View {
    @ObservedObject var cart: CartViewModel
    
    var body: some View {
        VStack {
            if cart.cartItems.isEmpty {
                Text("Your cart is empty")
                    .font(.title)
                    .padding()
            } else {
                List {
                    ForEach(cart.cartItems) { item in
                        HStack {
                            Image(item.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 50, height: 50)
                                .cornerRadius(8)
                                .transition(.scale)
                            
                            VStack(alignment: .leading) {
                                Text(item.name)
                                Text("$\(item.price, specifier: "%.2f")$")
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Button(action: {
                                cart.removeFromCart(item)
                            }) {
                                Image(systemName: "trash.fill")
                                    .foregroundColor(.red)
                                    .transition(.opacity)
                            }
                        }
                        .padding()
                        .animation(.easeInOut, value: cart.cartItems.count)
                    }
                }
                .navigationTitle(Text("Cart"))
                .toolbar {
                    Text("Total: $\(cart.totalPrice, specifier: "%.2f")$")
                        .bold()
                        .transition(.opacity)
                }
                
                NavigationLink(destination: CheckoutView(cart: cart)) {
                    Text("Proceed to checkout")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding()
            }
        }
    }
}

#Preview {
    NavigationStack {
        CardView(cart: CartViewModel(cartItems: [
            Product(name: "Energy drink", price: 1.20, image: "energy_drink"),
            Product(name: "Cookies", price: 0.90, image: "cookies"),
        ]))
    }
}
