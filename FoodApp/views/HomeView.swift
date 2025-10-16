//
//  HomeView.swift
//  FoodApp
//
//  Created by Harwinder Kaur on 2025-09-29.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image("title-logo")
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(10)
                    .shadow(radius: 5)
                
                Text("Welcome to HrAmmie's Foods")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("At My Food Delight, we serve fresh local cuisine with love and passion. Our menu is crafted daily using seasonal ingredients.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding(.top)
        }
        .navigationTitle("Home")
    }
}
