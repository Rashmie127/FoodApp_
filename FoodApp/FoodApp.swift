//
//  FoodAppApp.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-22.
//
import SwiftUI

@main
struct FoodAppApp: App {
    @StateObject private var orderManager = OrderManager.shared
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(orderManager)
        }
    }
}
