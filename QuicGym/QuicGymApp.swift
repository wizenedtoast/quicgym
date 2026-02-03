//
//  QuicGymApp.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/5/26.
//

import SwiftData
import SwiftUI

@main
struct QuicGymApp: App {
    var body: some Scene {
        WindowGroup {
            MainView()
        }
        .modelContainer(for: [
            Exercise.self,
            ExerciseSet.self,
            WeightSet.self,
            RunningSet.self,
            Workout.self,
        ])
    }
}
