//
//  WorkoutEntryView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/10/26.
//

import SwiftData
import SwiftUI

struct WorkoutEntryView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @Query(sort: [SortDescriptor(\Exercise.name, order: .forward)]) private
        var exercises: [Exercise]

    @State var workout: Workout
    @State private var exerciseEntryIDs: [UUID] = []
    @State private var existingExercises: [Exercise] = []
    @State private var showDeleteConfirmation: Bool = false

    init(workout: Workout = Workout(title: "New Workout")) {
        self._workout = State(initialValue: workout)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, pinnedViews: .sectionHeaders) {
                    Section {
                        ForEach(existingExercises, id: \.id) { exercise in
                            ExerciseEntryView(
                                workout: workout,
                                selectedExercise: exercise,
                                onDelete: { e in
                                    withAnimation {
                                        delete(exercise: e)
                                    }
                                }
                            )
                        }
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2.5)
                    } header: {
                        GlassEffectContainer {
                            HStack {
                                VStack {
                                    TextField("Title", text: $workout.title)
                                        .fixedSize()

                                    Spacer()

                                    DatePicker(
                                        selection: $workout.date,
                                        displayedComponents: .date,
                                        label: { Text("") }
                                    )
                                    .fixedSize()
                                    .frame(alignment: .leading)
                                }

                                Spacer()

                                Menu {
                                    ForEach(exercises) { exercise in
                                        Button {
                                            withAnimation {
                                                add(exercise: exercise)
                                            }

                                        } label: {
                                            Text(exercise.name)
                                        }
                                        .disabled(
                                            existingExercises.contains(exercise)
                                        )
                                    }
                                } label: {
                                    Image("figure.run.circle.fill.badge.plus")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 70, height: 70)  // bigger icon

                                }
                                .buttonStyle(.automatic)

                                Spacer()

                                StopwatchView(workout: workout)
                            }
                        }
                        .padding(20)
                        .glassEffect(in: .rect(cornerRadius: 16.0))
                    }
                    .padding(.horizontal)
                }
            }
        }
        .onAppear {
            context.insert(workout)
            existingExercises = Array(Set(workout.sets.map { $0.exercise }))
                .sorted { $0.name < $1.name }
        }
        //        .scrollDismissesKeyboard(.interactively)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "checkmark")
                }
                .foregroundStyle(.white)
                .tint(.green)
                .buttonStyle(.glassProminent)
            }
        }
        .navigationTitle(workout.title)
    }

    private func add(exercise: Exercise) {
        existingExercises.append(exercise)
    }

    private func delete(exercise: Exercise) {
        existingExercises = existingExercises.filter { $0 != exercise }
    }
}

#Preview {
    WorkoutEntryView()
        .modelContainer(for: [
            Exercise.self,
            ExerciseSet.self,
            WeightSet.self,
            RunningSet.self,
            Workout.self,
        ])
}
