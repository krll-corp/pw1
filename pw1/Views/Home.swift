//
//  Home.swift
//  pw1
//
//  Created by Kyryll Kochkin on 12/16/25.
//

import SwiftUI

struct Home: View {
    @State private var isVisible: Bool = false
    
    var body: some View {
        ZStack {
            Text("Welcome to the app!")
                .bold()
                .scaleEffect(isVisible ? 1.0 : 0.5)
                .opacity(isVisible ? 1.0 : 0.0)
            
            VStack {
                Spacer()
                Text("Here you can manage your profile, tasks, and health data.")
                    .multilineTextAlignment(.center)
                    .frame(width: 400)
                    .padding(.bottom, 100)
                    .opacity(isVisible ? 1.0 : 0.0)
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                isVisible = true
            }
        }
    }
}

#Preview {
    Home()
}
