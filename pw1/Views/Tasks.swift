//
//  Tasks.swift
//  pw1
//
//  Created by Kyryll Kochkin on 12/16/25.
//

import SwiftUI

struct Task: Identifiable {
    let id = UUID()
    let name: String
    let deadline: String
    let description: String
}

struct Tasks: View {
    let tasks = [
        Task(name: "Practical Work 1", deadline: "20.12.2025", description: "Creating a mobile application"),
        Task(name: "Practical Work 2", deadline: "15.01.2026", description: "Working with API"),
        Task(name: "Practical Work 3", deadline: "01.02.2026", description: "Database integration"),
        Task(name: "Course Project", deadline: "15.05.2026", description: "Full-fledged mobile app"),
        Task(name: "Exam", deadline: "01.06.2026", description: "Final assessment")
    ]
    
    var body: some View {
        NavigationView {
            List(tasks) { task in
                VStack(alignment: .leading, spacing: 5) {
                    Text(task.name)
                        .font(.headline)
                    Text("Deadline: \(task.deadline)")
                        .font(.subheadline)
                        .foregroundColor(.red)
                    Text(task.description)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding(.vertical, 5)
            }
            .navigationTitle("Tasks")
        }
    }
}

#Preview {
    Tasks()
}
