//
//  MainTabView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-11.
//

import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var orderManager: OrderManager

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            // Use the menu list you created earlier
            MenuListView()
                .tabItem {
                    Label("Menu", systemImage: "list.bullet")
                }

            // Cart view (shows cart items, proceed to payment)
            CartView()
                .tabItem {
                    Label("Cart", systemImage: "cart")
                }

            // Orders / past orders
            OrdersView() // or OrderListView() — swap if your file is named differently
                .tabItem {
                    Label("Orders", systemImage: "tray.full")
                }

            // Optional additional tabs
            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }

            GalleryView()
                .tabItem {
                    Label("Gallery", systemImage: "photo.on.rectangle")
                }
        }
        .accentColor(.orange)
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
            .environmentObject(OrderManager.shared)
    }
}
