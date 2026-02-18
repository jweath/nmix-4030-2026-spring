import SwiftUI

struct FlashcardView: View {
    let card: Flashcard
    @Binding var isFavorite: Bool
    var onEdit: () -> Void = {}
    @State private var isFlipped = false
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            // Front
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .overlay(
                    Text(card.front)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .padding()
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(colorScheme == .dark ? 0.6 : 0.15), radius: 10, x: 8, y: 8)
                .shadow(color: Color.white.opacity(colorScheme == .dark ? 0.06 : 0.7), radius: 10, x: -8, y: -8)
                .opacity(isFlipped ? 0 : 1)

            // Back
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .overlay(
                    Text(card.back)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                        .padding()
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(colorScheme == .dark ? 0.6 : 0.15), radius: 10, x: 8, y: 8)
                .shadow(color: Color.white.opacity(colorScheme == .dark ? 0.06 : 0.7), radius: 10, x: -8, y: -8)
                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                .opacity(isFlipped ? 1 : 0)
        }
        .frame(maxWidth: .infinity, minHeight: 240, maxHeight: 320)
        .padding()
        .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0), perspective: 0.6)
        .animation(.spring(response: 0.5, dampingFraction: 0.85), value: isFlipped)
        .onTapGesture { isFlipped.toggle() }
        .overlay(alignment: .bottomLeading) {
            HStack(spacing: 8) {
                Button(action: {
                    onEdit()
                }) {
                    Image(systemName: "pencil")
                        .foregroundStyle(.primary)
                        .padding(10)
                        .background(.thinMaterial, in: Circle())
                }
                if !card.tags.isEmpty {
                    Image(systemName: "tag")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(8)
                        .background(.thinMaterial, in: Circle())
                }
            }
            .padding()
        }
        .overlay(alignment: .bottomTrailing) {
            Button(action: {
                isFavorite.toggle()
            }) {
                Image(systemName: isFavorite ? "star.fill" : "star")
                    .foregroundStyle(isFavorite ? .yellow : .secondary)
                    .padding(10)
                    .background(.thinMaterial, in: Circle())
            }
            .padding()
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }
}

#Preview {
    @State var fav = false
    FlashcardView(card: .init(front: "Front", back: "Back", tags: ["Demo"]), isFavorite: $fav)
        .padding()
}
