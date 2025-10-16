//
//  CartView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-09.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var orderManager: OrderManager
    @State private var showPayment = false

    private var total: Double {
        orderManager.cartTotal
    }

    var body: some View {
        NavigationView {
            VStack {
                if orderManager.cartItems.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "cart")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 70)
                            .foregroundColor(.gray)
                        Text("Your cart is empty")
                            .foregroundColor(.secondary)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(orderManager.cartItems) { item in
                            HStack {
                                Image(item.menuItem.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .cornerRadius(8)
                                    .clipped()

                                VStack(alignment: .leading) {
                                    Text(item.menuItem.name).font(.headline)
                                    Text("Qty: \(item.quantity)").font(.subheadline).foregroundColor(.secondary)
                                    Text(String(format: "$%.2f", item.lineTotal)).font(.subheadline).foregroundColor(.green)
                                }

                                Spacer()

                                // delete single item button (calls a removal by id)
                                Button {
                                    orderManager.cartItems.removeAll { $0.id == item.id }
                                } label: {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                            .padding(.vertical, 6)
                        }
                        // Correct usage: .onDelete delivers IndexSet
                        .onDelete(perform: orderManager.removeFromCart)
                    }
                    .listStyle(InsetGroupedListStyle())

                    HStack {
                        Text("Total")
                            .font(.headline)
                        Spacer()
                        Text(String(format: "$%.2f", total))
                            .font(.headline)
                            .foregroundColor(.green)
                    }
                    .padding()

                    Button("Proceed to Payment") {
                        showPayment = true
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.horizontal)
                    .sheet(isPresented: $showPayment) {
                        PaymentView()
                            .environmentObject(orderManager)
                    }
                }
            }
            .navigationTitle("Cart")
        }
    }
}

#Preview {
    CartView().environmentObject(OrderManager.shared)
}
