//
//  ExerciseSetEntryView.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/11/26.
//

import SwiftData
import SwiftUI

struct ExerciseSetEntryView: View {
    let set: ExerciseSet

    var body: some View {
        switch set {
        case let weight as WeightSet:
            WeightSetEntryRow(set: weight)
        case let running as RunningSet:
            RunningSetEntryView(set: running)
        default:
            Text("Unsupported set type")
        }
    }
}

struct WeightSetEntryRow: View {
    @Bindable var set: WeightSet

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            TextField("Reps", value: $set.reps, format: .number)
                .keyboardType(.decimalPad)

            Text("x")

            TextField("Weight", value: $set.weight, format: .number)
                .keyboardType(.decimalPad)

            Spacer()

            Picker("Unit", selection: $set.unit) {
                ForEach(WeightUnit.allCases, id: \.self) { unitOption in
                    Text(unitOption.rawValue).tag(unitOption)
                }
            }
            .pickerStyle(.segmented)
        }
        .padding(.horizontal, 10)
    }
}

struct RunningSetEntryView: View {
    @Bindable var set: RunningSet

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            TextField("Duration", value: $set.duration, format: .number)
                .keyboardType(.decimalPad)

            Text("min x")

            TextField("Speed", value: $set.speed, format: .number)
                .keyboardType(.decimalPad)

            Spacer()

            Picker("Unit", selection: $set.unit) {
                ForEach(SpeedUnit.allCases, id: \.self) { unitOption in
                    Text(unitOption.rawValue).tag(unitOption)
                }
            }
            .pickerStyle(.segmented)
        }
        .padding(.horizontal, 10)
    }
}

#Preview {
    ExerciseSetEntryView(
        set: WeightSet(
            exercise: Exercise(name: "Test"),
            reps: 10,
            weight: 100,
            unit: .lb
        )
    )

    ExerciseSetEntryView(
        set: RunningSet(
            exercise: Exercise(name: "Test"),
            duration: 10,
            speed: 5,
            unit: .mph,
            incline: 0
        )
    )
}
