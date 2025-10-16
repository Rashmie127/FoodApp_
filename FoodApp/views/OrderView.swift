// OrderView.swift
// FoodApp
//
// Created by Harwinder Kaur on 2025-10-09.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var orderManager: OrderManager
    let menuItem: MenuItem

    @State private var quantity: Int = 1
    @State private var showConfirmation = false

    private var totalPrice: Double {
        menuItem.price * Double(quantity)
    }

    var body: some View {
        VStack(spacing: 16) {
            Image(menuItem.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 220)
                .cornerRadius(12)
                .shadow(radius: 4)

            Text(menuItem.name)
                .font(.title2)
                .fontWeight(.bold)

            Text(menuItem.description)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...20)
                .padding(.horizontal)

            Text(String(format: "Total: $%.2f", totalPrice))
                .font(.headline)
                .foregroundColor(.green)

            Button {
                // add to cart (do NOT call checkout here)
                orderManager.addToCart(menuItem, quantity: quantity)
                showConfirmation = true
            } label: {
                Text("Add to Cart")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            .alert(isPresented: $showConfirmation) {
                Alert(title: Text("Added to Cart"),
                      message: Text("\(menuItem.name) x\(quantity) added to cart."),
                      dismissButton: .default(Text("OK")))
            }

            Spacer()
        }
        .padding(.top)
        .navigationTitle(menuItem.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
