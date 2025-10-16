//
//  MenuDetailView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-08.
//

import SwiftUI

struct MenuDetailView: View {
    @EnvironmentObject var orderManager: OrderManager   // correct wrapper
    let menuItem: MenuItem

    @State private var quantity: Int = 1
    @State private var showConfirmation = false

    private var totalPrice: Double {
        menuItem.price * Double(quantity)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image(menuItem.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 240)
                    .cornerRadius(12)
                    .shadow(radius: 4)

                Text(menuItem.name)
                    .font(.title)
                    .fontWeight(.bold)

                Text(menuItem.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal)

                Stepper("Quantity: \(quantity)", value: $quantity, in: 1...20)
                    .padding(.horizontal)

                Text(String(format: "Total: $%.2f", totalPrice))
                    .font(.headline)
                    .foregroundColor(.green)

                Button {
                    // use the correct API name (no $ and exact method name)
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
                        .shadow(radius: 3)
                }
                .padding(.horizontal)
                .alert(isPresented: $showConfirmation) {
                    Alert(
                        title: Text("Added to Cart"),
                        message: Text("\(menuItem.name) x\(quantity) has been added to your cart."),
                        dismissButton: .default(Text("OK"))
                    )
                }

                Spacer()
            }
            .padding(.vertical)
        }
        .navigationTitle(menuItem.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MenuDetailView_Previews: PreviewProvider {
    static var previews: some View {
        MenuDetailView(menuItem: MenuItem(
            name: "Sample Pizza",
            description: "Delicious sample",
            price: 9.99,
            imageName: "pizza"
        ))
        .environmentObject(OrderManager.shared)
    }
}
