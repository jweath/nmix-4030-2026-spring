import Foundation

struct Flashcard: Identifiable, Hashable {
    let id: UUID
    var front: String
    var back: String
    var tags: [String]
    var isFavorite: Bool

    init(id: UUID = UUID(), front: String, back: String, tags: [String] = [], isFavorite: Bool = false) {
        self.id = id
        self.front = front
        self.back = back
        self.tags = tags
        self.isFavorite = isFavorite
    }
}

// Sample data for initial development
extension Array where Element == Flashcard {
    static var sample: [Flashcard] {
        [
            Flashcard(front: "Hola", back: "Hello (Spanish)", tags: ["Spanish", "Basics"], isFavorite: false),
            Flashcard(front: "Bonjour", back: "Hello (French)", tags: ["French", "Basics"], isFavorite: true),
            Flashcard(front: "ATP", back: "Cellular energy molecule", tags: ["Biology", "Chapter 3"], isFavorite: false),
            Flashcard(front: "O( n )", back: "Big-O linear time complexity", tags: ["CS", "Algorithms"], isFavorite: false)
        ]
    }
}
