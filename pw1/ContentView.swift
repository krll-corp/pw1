//
//  ContentView.swift
//  pw1
//
//  Created by Kyryll Kochkin on 12/16/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Home().tabItem {Label("Home", systemImage: "house")}
            Profile().tabItem {Label("Profile", systemImage: "person.circle")}
            Tasks().tabItem {Label("Tasks", systemImage: "checkmark.circle") }
            Health().tabItem {Label("Health", systemImage: "heart.circle") }
            Storage().tabItem {Label("Storage", systemImage: "icloud") }
        }
    }
}

#Preview {
    ContentView()
}
