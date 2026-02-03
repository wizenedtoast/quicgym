import SwiftData
import SwiftUI

struct NewExerciseView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context

    @State private var name: String = ""
    @State private var kind: ExerciseKind = .weight

    var body: some View {
        NavigationStack {
            Form {
                Section("Exercise Name") {
                    TextField("Exercise Name", text: $name)

                }
                Section("Exercise Type") {
                    Picker("Type", selection: $kind) {
                        ForEach(ExerciseKind.allCases, id: \.self) {
                            kindOption in
                            Text(kindOption.rawValue).tag(kindOption)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle("New Exercise")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let exercise = Exercise(name: name, kind: kind)
                        context.insert(exercise)
                        dismiss()
                    }
                    .disabled(
                        name.trimmingCharacters(in: .whitespacesAndNewlines)
                            .isEmpty
                    )
                }
            }
        }
    }
}

#Preview {
    NewExerciseView()
        .modelContainer(for: [
            Exercise.self,
            ExerciseSet.self,
            WeightSet.self,
            RunningSet.self,
            Workout.self,
        ])
}
