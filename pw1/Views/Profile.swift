//
//  Profile.swift
//  pw1
//
//  Created by Kyryll Kochkin on 12/16/25.
//

import SwiftUI

struct Profile: View {
    var body: some View {
        NavigationView {
            VStack(spacing: 10) {
                Image("photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 250)
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                
                VStack(alignment: .leading, spacing: 12) {
                    ProfileRow(title: "Full Name", value: "Kyryll Kochkin")
                    ProfileRow(title: "Group", value: "ITШI-23-4")
                    ProfileRow(title: "None", value: "Computer Science")
                    ProfileRow(title: "Email", value: "kyryll@example.com")
                    ProfileRow(title: "Student ID", value: "12345678")
                    
                    Divider()
                    
                    Text("About Me")
                        .font(.headline)
                    Text("I like programming, ML. I once trained a model for 8 days straight on my laptop. I enjoy playing Factorio with my friends.")
                        .font(.body)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationTitle("Profile")
        }
    }
}

struct ProfileRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title + ":")
                .font(.subheadline)
                .foregroundColor(.gray)
                .frame(width: 120, alignment: .leading)
            Text(value)
                .font(.subheadline)
        }
    }
}

#Preview {
    Profile()
}
