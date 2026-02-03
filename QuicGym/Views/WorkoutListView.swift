//
//  WorkoutListView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/11/26.
//

import SwiftData
import SwiftUI

struct WorkoutListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: [SortDescriptor(\Workout.date, order: .forward)]) private
        var workouts: [Workout]

    var body: some View {
        NavigationStack {
            List {
                ForEach(workouts) { workout in
                    NavigationLink {
                        WorkoutEntryView(workout: workout)
                    } label: {
                        WorkoutView(workout: workout)
                    }
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Workouts")
            .frame(maxHeight: .infinity)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        WorkoutEntryView()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        guard let index = offsets.first else { return }
        let workout = workouts[index]
        context.delete(workout)
    }
}

#Preview {
    WorkoutListView()
        .modelContainer(for: [
            Exercise.self,
            ExerciseSet.self,
            WeightSet.self,
            RunningSet.self,
            Workout.self,
        ])
}
