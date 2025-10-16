//
//  OrderManager.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-04.
//

import SwiftUI
import Combine

// simple cart item
struct CartItem: Identifiable, Codable {
    let id: UUID
    let menuItem: MenuItem
    var quantity: Int

    init(id: UUID = UUID(), menuItem: MenuItem, quantity: Int) {
        self.id = id
        self.menuItem = menuItem
        self.quantity = quantity
    }

    var lineTotal: Double { menuItem.price * Double(quantity) }
}

// Order model (finalized order)
struct OrderRecord: Identifiable, Codable {
    let id: UUID
    let items: [CartItem]
    let total: Double
    let date: Date

    init(id: UUID = UUID(), items: [CartItem], total: Double, date: Date = Date()) {
        self.id = id
        self.items = items
        self.total = total
        self.date = date
    }
}

final class OrderManager: ObservableObject {
    static let shared = OrderManager()

    // cart (current items user is about to pay for)
    @Published var cartItems: [CartItem] = []

    // past orders (history)
    @Published var orders: [OrderRecord] = []

    private let storageKeyOrders = "savedOrders_v2"

    private init() {
        load()
    }

    // MARK: - Cart API
    func addToCart(_ menuItem: MenuItem, quantity: Int = 1) {
        if let idx = cartItems.firstIndex(where: { $0.menuItem.id == menuItem.id }) {
            cartItems[idx].quantity += quantity
        } else {
            cartItems.append(CartItem(menuItem: menuItem, quantity: quantity))
        }
    }

    func updateCartItem(_ item: CartItem, quantity: Int) {
        guard let idx = cartItems.firstIndex(where: { $0.id == item.id }) else { return }
        cartItems[idx].quantity = quantity
    }

    func removeFromCart(at offsets: IndexSet) {
        cartItems.remove(atOffsets: offsets)
    }

    func clearCart() {
        cartItems.removeAll()
    }

    var cartTotal: Double {
        cartItems.reduce(0) { $0 + $1.lineTotal }
    }

    // MARK: - Checkout
    /// Finalizes the current cart into an OrderRecord and clears cart.
    func checkout() {
        guard !cartItems.isEmpty else { return }
        let total = cartTotal
        let order = OrderRecord(items: cartItems, total: total)
        orders.append(order)
        save()
        clearCart()
    }

    // MARK: - Orders API (history)
    func removeOrder(at offsets: IndexSet) {
        orders.remove(atOffsets: offsets)
        save()
    }

    // MARK: - Persistence
    private func save() {
        if let data = try? JSONEncoder().encode(orders) {
            UserDefaults.standard.set(data, forKey: storageKeyOrders)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKeyOrders),
              let decoded = try? JSONDecoder().decode([OrderRecord].self, from: data) else {
            orders = []
            return
        }
        orders = decoded
    }
}
