//
//  ContentView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/5/26.
//

import SwiftData
import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            Tab("Exercises", systemImage: "list.bullet") {
                ExerciseListView()
            }

            Tab("Workouts", systemImage: "figure.run.square.stack.fill") {
                WorkoutListView()
            }
        }
    }
}

#Preview {
    MainView()
        .modelContainer(for: [
            Exercise.self,
            ExerciseSet.self,
            WeightSet.self,
            RunningSet.self,
            Workout.self,
        ])
}
