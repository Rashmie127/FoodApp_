//
//  TabContainer.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-23.
//

import SwiftUI

struct TabContainer: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            MenuView()
                .tabItem {
                    Label("Menu", systemImage: "list.bullet")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle.fill")
                }

            GalleryView()
                .tabItem {
                    Label("Gallery", systemImage: "photo.on.rectangle.angled")
                }
            MenuListView()
                  .tabItem {
                      Label("Menu", systemImage: "menucard")
                  }

              OrderListView()
                  .tabItem {
                      Label("My Order", systemImage: "cart.fill")
                  }
        }
    }
}
