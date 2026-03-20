//
//  Wishlist.swift
//  Wk3_HW
//
//  Created by Qian Hsu on 2026/3/19.
//

import SwiftUI

struct Wishlist: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "bookmark")
                    .font(.system(size: 48))
                    .foregroundStyle(.tint)
                Text("Wishlist")
                    .font(.largeTitle)
                    .bold()
                Text("This is where you can see your wishlist!")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Wishlist")
        }
    }
}

#Preview {
    HomeView()
}
