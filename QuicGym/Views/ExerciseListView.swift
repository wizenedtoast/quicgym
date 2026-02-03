import SwiftData
import SwiftUI

struct ExerciseListView: View {
    @Environment(\.modelContext) private var context

    @Query(sort: [SortDescriptor(\Exercise.name, order: .forward)]) private
        var exercises: [Exercise]

    @State private var exercisePendingDeletion: Exercise? = nil
    @State private var showDeleteConfirmation: Bool = false
    @State private var searchQuery = ""

    var filtered: [Exercise] {
        if searchQuery.isEmpty {
            return exercises
        }

        let filtered = exercises.compactMap { item in
            let containsQuery =
                item.name.range(of: searchQuery, options: .caseInsensitive)
                != nil

            return containsQuery ? item : nil
        }

        return filtered
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(filtered) { exercise in
                    Text(exercise.name)
                }
                .onDelete(perform: onDelete)
            }
            .navigationTitle("Exercises")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        NewExerciseView()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .alert(
                "Delete Exercise?",
                isPresented: $showDeleteConfirmation,
                presenting: exercisePendingDeletion
            ) { exercise in
                Button("Delete", role: .destructive) {
                    delete(exercise)
                }
                Button("Cancel", role: .cancel) {
                    exercisePendingDeletion = nil
                }
            } message: { exercise in
                Text(
                    "Deleting this exercise will delete any related information."
                )
            }
        }
        .searchable(text: $searchQuery)
        .searchToolbarBehavior(.minimize)
    }

    private func onDelete(at offsets: IndexSet) {
        // Determine if the selected exercise(s) have related sets
        guard let index = offsets.first else { return }
        let exercise = exercises[index]
        if hasRelatedSets(exercise) {
            // Ask for confirmation first
            exercisePendingDeletion = exercise
            showDeleteConfirmation = true
        } else {
            delete(exercise)
        }
    }

    private func hasRelatedSets(_ exercise: Exercise) -> Bool {
        return !(exercise.sets.isEmpty)
    }

    private func delete(_ exercise: Exercise) {
        context.delete(exercise)
        exercisePendingDeletion = nil
        showDeleteConfirmation = false
    }
}

#Preview {
    ExerciseListView()
        .modelContainer(for: [
            Exercise.self,
            ExerciseSet.self,
            WeightSet.self,
            RunningSet.self,
            Workout.self,
        ])
}
