import Foundation
import SwiftData

@Model
final class Exercise {
    private var _kind: String

    @Attribute(.unique) var name: String
    @Relationship(deleteRule: .cascade, inverse: \ExerciseSet.exercise)
    var sets = [ExerciseSet]()
    var kind: ExerciseKind {  // Public computed property
        get { ExerciseKind(rawValue: _kind) ?? .weight }
        set { _kind = newValue.rawValue }
    }

    init(name: String, kind: ExerciseKind = .weight) {
        self.name = name
        self._kind = kind.rawValue
    }
}

enum ExerciseKind: String, Codable, CaseIterable {
    case running
    case weight
}
