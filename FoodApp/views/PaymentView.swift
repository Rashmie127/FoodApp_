//
//  PaymentView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-09.
//

import SwiftUI

struct PaymentView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var orderManager: OrderManager

    @State private var cardNumber = ""
    @State private var expiry = ""
    @State private var cvv = ""
    @State private var showSuccess = false
    @State private var showingValidationError = false

    // compute amount from cart (live)
    private var totalAmount: Double { orderManager.cartTotal }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Card Information")) {
                    TextField("Card Number", text: $cardNumber)
                        .keyboardType(.numberPad)
                    TextField("Expiry (MM/YY)", text: $expiry)
                        .keyboardType(.numbersAndPunctuation)
                    SecureField("CVV", text: $cvv)
                        .keyboardType(.numberPad)
                }

                Section {
                    HStack {
                        Text("Total")
                        Spacer()
                        Text(String(format: "$%.2f", totalAmount))
                            .fontWeight(.bold)
                    }
                }

                Section {
                    Button(action: payNow) {
                        Text("Pay Now")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            .navigationTitle("Payment")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .alert("Payment Successful", isPresented: $showSuccess) {
                Button("OK") { dismiss() }
            } message: {
                Text("Thank you! Your order has been placed.")
            }
            .alert("Invalid card", isPresented: $showingValidationError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Please enter valid card details.")
            }
        }
    }

    // Simple client-side validation + checkout
    private func payNow() {
        let cleaned = cardNumber.replacingOccurrences(of: " ", with: "")
        guard cleaned.count >= 12 && expiry.count >= 3 && cvv.count >= 3 else {
            showingValidationError = true
            return
        }

        // simulate successful payment then checkout
        orderManager.checkout()
        showSuccess = true
    }
}

#Preview {
    PaymentView()
        .environmentObject(OrderManager.shared)
}
