import Foundation
import SwiftData

@Model
final class Workout {
    var title: String
    var date: Date
    var duration: TimeInterval = 0
    @Relationship(deleteRule: .cascade, inverse: \ExerciseSet.workout)
    var sets = [ExerciseSet]()

    init(title: String, date: Date = .now, duration: TimeInterval = 0) {
        self.title = title
        self.date = date
        self.duration = duration
    }
}
