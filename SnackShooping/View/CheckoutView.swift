//
//  CheckoutView.swift
//  SnackShooping
//
//  Created by Arnaldo Baumanis on 8/26/25.
//

import SwiftUI

struct CheckoutView: View {
    @ObservedObject var cart: CartViewModel
    @State private var isOrderPlaced: Bool = false
    @State private var paymentHandler = PaymentHandler()
    
    var body: some View {
        VStack {
            List {
                ForEach(cart.cartItems) { item in
                    HStack {
                        Image(item.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .cornerRadius(8)
                        
                        VStack(alignment: .leading) {
                            Text(item.name)
                            Text("$\(item.price, specifier: "%.2f")")
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                }
            }
            .navigationTitle("Checkout")
            
            Text("Total: $\(cart.totalPrice, specifier: "%.2f")")
            
            Button(action: placeOrder) {
                Text("Place Order")
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.green)
                    .cornerRadius(10)
            }
            .padding()
            .alert(isPresented: $isOrderPlaced) {
                Alert(title: Text("Order Placed!"), message: Text("Thank you for shooping with us!"), dismissButton: .default(Text("OK")))
            }
            
            PaymentButton(action: startApplePay)
                .frame(height: 50)
                .padding()
        }
    }
    
    func placeOrder() {
        isOrderPlaced = true
        cart.clearCart()
    }
    
    func startApplePay() {
        paymentHandler.startPayment(items: cart.cartItems, total: cart.totalPrice) { success in
            if success {
                placeOrder()
            }
        }
    }
}

#Preview {
    CheckoutView(cart: CartViewModel())
}
