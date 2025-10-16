//
//  MenuListView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-08.
//

import SwiftUI

struct MenuListView: View {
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
                            Text(item.name).font(.headline)
                            Text(item.description).font(.subheadline).foregroundColor(.secondary).lineLimit(2)
                            Text(String(format: "$%.2f", item.price)).foregroundColor(.green).font(.subheadline)
                        }
                        Spacer()
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Menu")
            .listStyle(InsetGroupedListStyle())
        }
    }
}
