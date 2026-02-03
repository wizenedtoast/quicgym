import Foundation
import SwiftData

@Model
class ExerciseSet {
    var exercise: Exercise
    var workout: Workout?

    init(exercise: Exercise) {
        self.exercise = exercise
    }
}
