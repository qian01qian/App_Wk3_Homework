//
//  MyBooks.swift
//  Wk3_HW
//
//  Created by Qian Hsu on 2026/3/19.
//

import SwiftUI

struct MyBooks: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "books.vertical")
                    .font(.system(size: 48))
                    .foregroundStyle(.tint)
                Text("My Books")
                
                    .font(.largeTitle)
                    .bold()
                Text("You can see your books here.")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
}
