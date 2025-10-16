//
//  OrdersView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-04.
//

import SwiftUI

struct OrdersView: View {
    @EnvironmentObject var orderManager: OrderManager

    var body: some View {
        NavigationView {
            VStack {
                if orderManager.orders.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "clock.arrow.circlepath")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 70)
                            .foregroundColor(.gray)
                        Text("No past orders")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(orderManager.orders) { record in
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("Order • \(record.date, style: .date)")
                                        .font(.headline)
                                    Spacer()
                                    Text(String(format: "$%.2f", record.total))
                                        .font(.subheadline)
                                        .foregroundColor(.green)
                                }

                                // show up to 3 item names for summary
                                ForEach(record.items.prefix(5)) { cartItem in
                                    HStack {
                                        Image(cartItem.menuItem.imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 44, height: 44)
                                            .cornerRadius(6)
                                            .clipped()

                                        VStack(alignment: .leading) {
                                            Text(cartItem.menuItem.name)
                                                .font(.subheadline)
                                            Text("Qty: \(cartItem.quantity)")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                        Spacer()
                                        Text(String(format: "$%.2f", cartItem.lineTotal))
                                            .font(.subheadline)
                                            .foregroundColor(.green)
                                    }
                                }
                            }
                            .padding(.vertical, 6)
                        }
                        .onDelete(perform: orderManager.removeOrder)
                    }
                    .listStyle(InsetGroupedListStyle())
                }
            }
            .navigationTitle("Order History")
        }
    }
}
