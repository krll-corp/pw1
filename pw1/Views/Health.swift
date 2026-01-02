//
//  Health.swift
//  pw1
//
//  Created by Kyryll Kochkin on 12/16/25.
//

import SwiftUI

struct Habit: Identifiable {
    let id = UUID()
    let name: String
    var isCompleted: Bool
}

struct Health: View {
    @State private var habits = [
        Habit(name: "Drink water", isCompleted: false),
        Habit(name: "Take a break", isCompleted: false),
        Habit(name: "Eye exercise", isCompleted: false),
        Habit(name: "Stretch", isCompleted: false),
        Habit(name: "Stand up", isCompleted: false)
    ]
    
    let tips = [
        "Every 20 minutes, look at an object 20 feet away for 20 seconds",
        "Maintain good posture - keep your back straight, feet on the floor",
        "Adjust lighting to avoid screen glare",
        "Take a break every 45-60 minutes",
        "Keep the screen at arm's length distance"
    ]
    
    var body: some View {
        NavigationView {
            List {
                // Health tips
                Section(header: Text("Useful Tips")) {
                    ForEach(tips, id: \.self) { tip in
                        Text(tip)
                            .font(.subheadline)
                            .padding(.vertical, 4)
                    }
                }
                
                // Habit tracker
                Section(header: Text("Today's Habit Tracker")) {
                    ForEach($habits) { $habit in
                        HStack {
                            Text(habit.name)
                            Spacer()
                            Image(systemName: habit.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(habit.isCompleted ? .green : .gray)
                                .font(.title2)
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            habit.isCompleted.toggle()
                        }
                    }
                }
                
                // Exercises
                Section(header: Text("Stretching Exercises")) {
                    Text("1. Turn your head left and right 10 times")
                    Text("2. Raise and lower your shoulders 10 times")
                    Text("3. Do 10 squats")
                    Text("4. Stretch upward with arms above your head")
                    Text("5. Make circular motions with your wrists")
                }
            }
            .navigationTitle("Health")
        }
    }
}

#Preview {
    Health()
}
