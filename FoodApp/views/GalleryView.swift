//
//  GalleryView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-30.
//

import SwiftUI

struct GalleryView: View {
    
    let categories: [GalleryCategory] = [
        GalleryCategory(
            name: "Breakfast",
            imageName: "breakfast",
            items: [
                GalleryItem(name: "Pancakes", imageName: "pancakes"),
                GalleryItem(name: "Omelet", imageName: "omelet"),
                GalleryItem(name: "Smoothie", imageName: "smoothie")
            ]
        ),
        GalleryCategory(
            name: "Lunch",
            imageName: "lunch",
            items: [
                GalleryItem(name: "Veggie Wrap", imageName: "wrap 1"),
                GalleryItem(name: "Caesar Salad", imageName: "salad 1"),
                GalleryItem(name: "Biryani", imageName: "biryani")
            ]
        ),
        GalleryCategory(
            name: "Dinner",
            imageName: "dinner",
            items: [
                GalleryItem(name: "Tandoori Tikka Masala", imageName: "tikka 1"),
                GalleryItem(name: "Margherita Pizza", imageName: "pizza 1"),
                GalleryItem(name: "Pasta Alfredo", imageName: "pasta 1")
            ]
        ),
        GalleryCategory(
            name: "Desserts",
            imageName: "desserts",
            items: [
                GalleryItem(name: "Chocolate Cake", imageName: "cake"),
                GalleryItem(name: "Ice Cream", imageName: "icecream"),
                GalleryItem(name: "Fruit Tart", imageName: "tart")
            ]
        ),
        GalleryCategory(
            name: "Drinks",
            imageName: "drinks",
            items: [
                GalleryItem(name: "Coffee", imageName: "coffee"),
                GalleryItem(name: "Mango Juice", imageName: "juice"),
                GalleryItem(name: "Mocktail", imageName: "mocktail")
            ]
        )
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    ForEach(categories) { category in
                        NavigationLink(destination: GalleryDetailView(category: category)) {
                            VStack {
                                Image(category.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 160, height: 120)
                                    .clipped()
                                    .cornerRadius(10)
                                    .shadow(radius: 4)
                                
                                Text(category.name)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Gallery")
        }
    }
}

// MARK: - Detail View
struct GalleryDetailView: View {
    let category: GalleryCategory
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(category.items) { item in
                    VStack {
                        Image(item.imageName)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 180)
                            .clipped()
                            .cornerRadius(12)
                            .shadow(radius: 5)
                        
                        Text(item.name)
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.top)
        }
        .navigationTitle(category.name)
    }
}

// MARK: - Models
struct GalleryCategory: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let items: [GalleryItem]
}

struct GalleryItem: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
}
