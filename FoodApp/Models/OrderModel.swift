//
//  OrderModel.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-10-04.
//

import Foundation

struct Order: Identifiable, Codable {
    let id: UUID
    let item: MenuItem
    let quantity: Int
    let total: Double
    let date: Date

    init(id: UUID = UUID(), item: MenuItem, quantity: Int, total: Double, date: Date = Date()) {
        self.id = id
        self.item = item
        self.quantity = quantity
        self.total = total
        self.date = date
    }

    // convenience computed property
    var totalPrice: Double { total }
    struct OrderRecord: Identifiable, Codable {
        let id: UUID
        let items: [CartItem]
        let total: Double
        let date: Date
    }

}
