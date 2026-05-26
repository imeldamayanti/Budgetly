//
//  ContentView.swift
//  MyBaliApp
//
//  Created by Ivan on 03/03/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Screen1View()
                .tabItem {
                    Label("Home",  systemImage: "house")
                }

            Screen2View()
                .tabItem {
                    Label("Foods", systemImage: "fork.knife")
                }
        }
        .tint(.primaryGreen)
    }
}

#Preview {
    ContentView()
}
