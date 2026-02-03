//
//  WorkoutView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/11/26.
//

import SwiftUI

struct WorkoutView: View {
    @State var workout: Workout?

    let formatter: DateComponentsFormatter = {
        let formatter = DateComponentsFormatter()
        formatter.zeroFormattingBehavior = .pad
        formatter.unitsStyle = .positional
        formatter.allowedUnits = [.hour, .minute]
        return formatter
    }()

    var body: some View {
        if let workout = workout {
            VStack {
                HStack {
                    Text(workout.title)
                        .font(.headline)
                    Spacer()
                    Text(formatter.string(from: workout.duration) ?? "00:00")
                    Spacer()
                    Text(
                        workout.date.formatted(
                            date: .abbreviated,
                            time: .omitted
                        )
                    )
                }

                ForEach(getExercises(), id: \.id) { exercise in
                    VStack {
                        HStack {
                            Text(exercise.name)
                                .font(.subheadline).bold()
                            Spacer()
                        }

                        ScrollView(.horizontal) {
                            HStack {
                                ForEach(
                                    workout.sets.filter {
                                        $0.exercise == exercise
                                    },
                                    id: \.id
                                ) { set in
                                    switch set {
                                    case let weightSet as WeightSet:
                                        Text(
                                            "\(weightSet.reps) x \(weightSet.weight, specifier: "%.1f") \(weightSet.unit.rawValue)"
                                        ).font(.body)
                                    case let runningSet as RunningSet:
                                        Text(
                                            "\(runningSet.duration, specifier: "%.1f") min x \(runningSet.speed, specifier: "%.1f") \(runningSet.unit.rawValue)"
                                        ).font(.body)
                                            .frame(minWidth: 100)
                                    default:
                                        Text("Unknown set type")
                                    }
                                }
                                Spacer()
                            }
                        }
                        .frame(height: 5)
                    }.padding(.horizontal)
                }

            }
        }
    }

    private func getExercises() -> [Exercise] {
        guard let workout else { return [] }
        var exercises: [Exercise] = []
        for set in workout.sets {
            if !exercises.contains(set.exercise) {
                exercises.append(set.exercise)
            }
        }
        return exercises
    }
}

#Preview {
    WorkoutView(
        workout: Workout(title: "Test Workout", date: Date(), duration: 1.1)
    )
}
