//
//  WeightSet.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/7/26.
//

import Foundation
import SwiftData

@available(iOS 26.0, *)
@Model
final class WeightSet: ExerciseSet {
    private var _unit: String  // Stored internally
    var reps: Int
    var weight: Double
    var unit: WeightUnit {  // Public computed property
        get { WeightUnit(rawValue: _unit) ?? .lb }
        set { _unit = newValue.rawValue }
    }

    init(exercise: Exercise, reps: Int, weight: Double, unit: WeightUnit) {
        self.reps = reps
        self.weight = weight
        self._unit = unit.rawValue
        super.init(exercise: exercise)
    }
}

enum WeightUnit: String, Codable, CaseIterable {
    case lb = "lbs"
    case kg = "kg"
}
