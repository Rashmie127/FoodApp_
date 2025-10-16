//
//  MenuView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-29.
//

import SwiftUI

struct MenuView: View {
    @EnvironmentObject var orderManager: OrderManager

    var body: some View {
        NavigationView {
            List(menuItems) { item in
                NavigationLink(destination: MenuDetailView(menuItem: item)) {
                    HStack(spacing: 12) {
                        Image(item.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 70, height: 70)
                            .cornerRadius(8)
                            .clipped()

                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.name)
                                .font(.headline)
                            Text(item.description)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                            Text(String(format: "$%.2f", item.price))
                                .font(.subheadline)
                                .foregroundColor(.green)
                        }

                        Spacer()

                        Button(action: {
                            orderManager.addToCart(item)
                        }) {
                            Label("Add", systemImage: "cart.badge.plus")
                                .padding(8)
                                .background(Color.orange)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Menu")
            .listStyle(InsetGroupedListStyle())
        }
    }
}

#Preview {
    MenuView()
        .environmentObject(OrderManager.shared)
}
