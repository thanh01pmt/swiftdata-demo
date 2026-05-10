# Change: Add Person Detail View

## Why
Users need to view more detailed information about a person beyond just their name and age in the list.

## What Changes
- Add a new `PersonDetailView` to show name, age, and creation date.
- Update `ContentView` to navigate to the detail view when a list item is selected.
- (Optional) Use `NavigationSplitView`'s detail area for selection.

## Impact
- Specs: `person-management`
- Code: `ContentView.swift`, `PersonDetailView.swift` (new)
