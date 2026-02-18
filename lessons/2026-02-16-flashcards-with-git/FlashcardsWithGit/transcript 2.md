import SwiftUI

struct FlashcardView: View {
    var flashcard: Flashcard

    var body: some View {
        VStack {
            Text(flashcard.question)
                .font(.headline)
            Text(flashcard.answer)
                .font(.subheadline)
        }
    }
}

struct ReviewView: View {
    @State private var isPresentingEditor = false
    @State private var selectedFlashcard: Flashcard?

    var body: some View {
        Button(action: {
            selectedFlashcard = Flashcard(question: "Sample", answer: "Answer")
            isPresentingEditor = true
        }) {
            Text("Edit Flashcard")
        }
        .sheet(isPresented: $isPresentingEditor) {
            if let flashcard = selectedFlashcard {
                FlashcardEditor(flashcard: flashcard)
            }
        }
    }
}

struct FlashcardEditor: View {
    var flashcard: Flashcard

    var body: some View {
        Text("Editing \(flashcard.question)")
    }
}

struct Flashcard {
    var question: String
    var answer: String
}
