[2026-02-16 12:18] Instructor: We're about to end class. Take a minute, and summarize some key concepts we've gone over today. Something like, I don't know, 1-2 dozen things at most would be great. Be extra extra sure to append that list to our transcipt.md file

[2026-02-16 12:18] Assistant: Here are today’s key concepts and takeaways:
- SwiftUI views are structs: lightweight descriptions of UI.
- var body: some View describes what the UI should look like right now.
- Opaque return types (some View) keep code readable without naming complex types.
- State is “what the app knows right now”; UI is a function of state.
- Change state → SwiftUI recomputes body and updates the screen.
- Keep state local when possible (single source of truth for a screen).
- ContentView as an entry point that delegates to a real screen (ReviewView).
- ReviewView state: cards, selectedTags, useShuffle, showingEditor, editingCard.
- Computed values: allTags and filteredCards (filter by tags, optionally shuffle).
- Tag chips UI: tap to toggle membership in selectedTags.
- Flip animation with rotation3DEffect and perspective for realism.
- Back-face text fix: rotate the back content 180° so it’s readable.
- Favorite/star and edit/pencil as overlays on the card.
- Simple, neumorphic card styling: background, subtle border, dual shadows.
- Editor sheet pattern: present a form, save updates or insert new card.
- Binding to a specific item in an array: find index, return $array[index].
- Toolbar basics: Shuffle/Unshuffle and a + button to add a card.
- Error hygiene: a single typo (like Timport) can cascade into many errors.
- Always Be Logging (ABL): keep verbatim transcripts for learning and review.

