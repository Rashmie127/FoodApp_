//
//  AboutView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-29.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // 🍽️ Hero Image
                Image("restaurant_about")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()
                    .cornerRadius(12)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                
                // 📝 Title
                Text("About Us")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                    .padding(.top, 10)
                
                // 🥘 Story
                Text("My Food Delight was founded in 2025 with a mission to bring wholesome and delicious meals to our community. Our chefs blend tradition and innovation, sourcing local produce and regional flavors to create a unique dining experience.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal)
                
                Divider().padding(.horizontal)
                
                // 📞 Contact Info
                VStack(spacing: 8) {
                    Text("📍 13 Young Garden Crescent, Brampton, ON")
                    Text("📞 (403) 831-5643")
                    Text("✉️ info@myfooddelight.com")
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // 🗺️ View on Map Button
                Button(action: {
                    openMapForPlace()
                }) {
                    Label("View on Map", systemImage: "map")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
                
                // 📞 Call Now Button
                Button(action: {
                    callNumber(phoneNumber: "4038315643")
                }) {
                    Label("Call Now", systemImage: "phone.fill")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("About")
    }
    
    // 🔗 Function to open Apple Maps
    private func openMapForPlace() {
        let address = "13 Young Garden Crescent, Brampton, ON"
        let encodedAddress = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        if let url = URL(string: "http://maps.apple.com/?q=\(encodedAddress)") {
            UIApplication.shared.open(url)
        }
    }
    
    // 📞 Function to call phone number
    private func callNumber(phoneNumber: String) {
        if let url = URL(string: "tel://\(phoneNumber)"),
           UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
        }
    }
}
