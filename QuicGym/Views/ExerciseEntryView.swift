//
//  WorkoutEntryView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/5/26.
//

import SwiftData
import SwiftUI

struct ExerciseEntryView: View {
    @Environment(\.modelContext) private var context

    @Query(sort: [SortDescriptor(\Exercise.name, order: .forward)]) private
        var exercises: [Exercise]

    @Bindable var workout: Workout

    @State var selectedExercise: Exercise
    @State var sets: [ExerciseSet] = []
    @State private var showDeleteConfirmation: Bool = false

    let onDelete: (Exercise) -> Void

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(selectedExercise.name)
                    .font(.headline)

                Spacer()

                Button {
                    withAnimation {
                        addSet()
                    }
                } label: {
                    Image(systemName: "plus")
                }
                .buttonStyle(.glass)

                Button {
                    withAnimation {
                        deleteSet()
                    }
                } label: {
                    Image(systemName: "minus.circle")
                }
                .buttonStyle(.glass)
                .tint(.red)
                .contextMenu {
                    Button(role: .destructive) {
                        withAnimation {
                            deleteAll()
                        }
                    } label: {
                        Text("Delete all")
                    }
                }
            }

            Divider()

            LazyVStack {
                ForEach($sets) {
                    set in
                    ExerciseSetEntryView(set: set.wrappedValue)
                }
            }

        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16).stroke(
                selectedExercise.kind == .weight ? .blue : .green
            )
        }
        .onAppear {
            updateSets()
        }
        .onChange(of: selectedExercise) {
            updateSets()
        }
    }

    private func addSet() {
        switch selectedExercise.kind {
        case .weight:
            addWeightSet(lastSet: sets.last as? WeightSet)
        case .running:
            addRunningSet(lastSet: sets.last as? RunningSet)
        }
        updateSets()
    }

    private func addWeightSet(lastSet: WeightSet?) {
        if let lastSet {
            workout.sets.append(
                WeightSet(
                    exercise: selectedExercise,
                    reps: lastSet.reps,
                    weight: lastSet.weight,
                    unit: lastSet.unit
                )
            )
        } else {
            workout.sets.append(
                WeightSet(
                    exercise: selectedExercise,
                    reps: 1,
                    weight: 10,
                    unit: .lb
                )
            )
        }
    }

    private func addRunningSet(lastSet: RunningSet?) {
        if let lastSet {
            workout.sets.append(
                RunningSet(
                    exercise: selectedExercise,
                    duration: lastSet.duration,
                    speed: lastSet.speed,
                    unit: lastSet.unit,
                    incline: 0
                )
            )
        } else {
            workout.sets.append(
                RunningSet(
                    exercise: selectedExercise,
                    duration: 1,
                    speed: 1,
                    unit: .mph,
                    incline: 0
                )
            )
        }
    }

    private func updateSets() {
        sets = workout.sets.filter {
            $0.exercise == selectedExercise
        }
    }

    private func deleteSet() {
        guard let set = sets.popLast() else { return }
        workout.sets.removeAll { $0 == set }
    }

    private func deleteAll() {
        onDelete(selectedExercise)
        sets.forEach { set in
            sets = sets.filter { $0 != set }
            workout.sets.removeAll(where: { $0 == set })
            context.delete(set)
        }
    }
}

#Preview {
    //    ExerciseEntryView(workout: Workout(title: "test", date: Date()))
    //        .modelContainer(SampleData.shared.modelContainer)
}
