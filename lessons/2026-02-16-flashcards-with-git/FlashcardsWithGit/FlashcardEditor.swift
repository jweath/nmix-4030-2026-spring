import SwiftUI

struct FlashcardEditor: View {
    @Binding var card: Flashcard?
    var save: (Flashcard?) -> Void
    @Environment(\.dismiss) private var dismiss

    @State private var front: String = ""
    @State private var back: String = ""
    @State private var tagsText: String = ""
    @State private var isFavorite: Bool = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Front") {
                    TextEditor(text: $front)
                        .frame(minHeight: 100, maxHeight: 150)
                }
                Section("Back") {
                    TextEditor(text: $back)
                        .frame(minHeight: 100, maxHeight: 150)
                }
                Section("Tags (comma-separated)") {
                    TextField("e.g. Biology, Chapter 3", text: $tagsText)
                }
                Section {
                    Toggle("Favorite", isOn: $isFavorite)
                }
            }
            .navigationTitle(card == nil ? "New Card" : "Edit Card")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let tags = tagsText.split(separator: ",").map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }
                        let current = card ?? Flashcard(front: "", back: "")
                        let updated = Flashcard(id: current.id, front: front, back: back, tags: tags, isFavorite: isFavorite)
                        save(updated)
                        dismiss()
                    }
                    .disabled(front.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || back.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .onAppear {
                if let existing = card {
                    front = existing.front
                    back = existing.back
                    tagsText = existing.tags.joined(separator: ", ")
                    isFavorite = existing.isFavorite
                } else {
                    front = ""
                    back = ""
                    tagsText = ""
                    isFavorite = false
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var card: Flashcard? = Flashcard(front: "Hola", back: "Hello (Spanish)", tags: ["Spanish", "Basics"])    
    FlashcardEditor(card: $card, save: { _ in })
}
