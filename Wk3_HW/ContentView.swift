//
//  ContentView.swift
//  Wk3_HW
//
//  Created by Qian Hsu on 2026/3/19.
//

import SwiftUI

struct Book: Identifiable{
    let id = UUID()
    let b_title:String
    let b_author:String
    let b_image:String
    var b_rating: Int = 0
    let b_description:String
    let b_price: Double
}

struct ContentView: View {
    var body: some View {
        TabView{
            // 設定第一頁為首頁的呈現
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            // 第二個標籤
            Wishlist()
                .tabItem {
                    Image(systemName: "bookmark")
                    Text("Wishlist")
                }
                .accentColor(.purple)
            // 第三個標籤
            MyBooks()
                .tabItem {
                    Image(systemName: "books.vertical")
                    Text("My Books")
                    .accentColor(.purple)
                }
            .accentColor(.purple)
            .preferredColorScheme(.light)
        }
    }
}


#Preview {
    ContentView()
}
