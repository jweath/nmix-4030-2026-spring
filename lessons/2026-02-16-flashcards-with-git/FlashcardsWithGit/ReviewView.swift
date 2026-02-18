import SwiftUI

struct ReviewView: View {
    @State private var cards: [Flashcard] = .sample
    @State private var selectedTags: Set<String> = []
    @State private var useShuffle = false
    @State private var showingEditor = false
    @State private var editingCard: Flashcard? = nil

    private var allTags: [String] {
        Array(Set(cards.flatMap { $0.tags })).sorted()
    }

    private var filteredCards: [Flashcard] {
        let base = cards.filter { selectedTags.isEmpty || !Set($0.tags).isDisjoint(with: selectedTags) }
        return useShuffle ? base.shuffled() : base
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Tag filter
                if !allTags.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(allTags, id: \.self) { tag in
                                let isOn = selectedTags.contains(tag)
                                Text(tag)
                                    .font(.footnote)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(isOn ? Color.accentColor.opacity(0.2) : Color.secondary.opacity(0.1))
                                    .foregroundStyle(isOn ? Color.accentColor : .primary)
                                    .clipShape(Capsule())
                                    .onTapGesture {
                                        if isOn { selectedTags.remove(tag) } else { selectedTags.insert(tag) }
                                    }
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                if filteredCards.isEmpty {
                    ContentUnavailableView("No cards to review", systemImage: "rectangle.stack", description: Text("Adjust your tag filters or add more cards."))
                        .padding()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredCards) { card in
                                FlashcardView(card: card, isFavorite: binding(for: card).isFavorite) {
                                    editingCard = card
                                    showingEditor = true
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                }

                Spacer(minLength: 0)
            }
            .navigationTitle("Flashie")
            .toolbar { toolbarContent }
            .sheet(isPresented: $showingEditor) {
                FlashcardEditor(card: Binding(get: { editingCard }, set: { editingCard = $0 })) { updated in
                    if let updated = updated {
                        if let idx = cards.firstIndex(where: { $0.id == updated.id }) {
                            cards[idx] = updated
                        } else {
                            cards.insert(updated, at: 0)
                        }
                    }
                }
            }
        }
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button(useShuffle ? "Unshuffle" : "Shuffle") { useShuffle.toggle() }
        }
        ToolbarItem(placement: .topBarTrailing) {
            Button(action: {
                editingCard = Flashcard(front: "", back: "", tags: [])
                showingEditor = true
            }) {
                Image(systemName: "plus")
            }
        }
    }

    private func binding(for card: Flashcard) -> Binding<Flashcard> {
        guard let index = cards.firstIndex(of: card) else {
            return .constant(card)
        }
        return $cards[index]
    }
}

private struct FlashcardRow: View {
    @Binding var card: Flashcard
    var body: some View {
        FlashcardView(card: card, isFavorite: $card.isFavorite)
            .padding(.horizontal)
    }
}

#Preview {
    ReviewView()
}
