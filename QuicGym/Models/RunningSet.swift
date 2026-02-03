//
//  RunningSet.swift
//  QuicGym
//
//  Created by Marco Vasquez on 1/7/26.
//

import Foundation
import SwiftData

@available(iOS 26.0, *)
@Model
final class RunningSet: ExerciseSet {
    private var _unit: String
    var unit: SpeedUnit {
        get { SpeedUnit(rawValue: _unit) ?? .mph }
        set { _unit = newValue.rawValue }
    }
    var duration: Double
    var speed: Double
    var incline: Double

    init(
        exercise: Exercise,
        duration: Double,
        speed: Double,
        unit: SpeedUnit,
        incline: Double = 0
    ) {
        self.duration = duration
        self.speed = speed
        self._unit = unit.rawValue
        self.incline = incline
        super.init(exercise: exercise)
    }
}

enum SpeedUnit: String, Codable, CaseIterable {
    case mph
    case kph
}
