# SwiftDataDemo

## About
A simple SwiftData project demonstrating CRUD operations for Person objects.

---

## Architecture Rules
- Use SwiftData for persistence.
- SwiftUI for the UI.
- MVVM or simple View-Model structure.

---

## AI Agent Change Flow
Before implementing any non-trivial change:
1. Read this file and relevant .ai/ files.
2. Run: openspec list and openspec list --specs
3. Create proposal: openspec/changes/{change-id}/proposal.md
4. Get approval, then implement tasks.
5. Verify: openspec validate --strict
6. Archive: openspec archive {change-id} --yes

---

## AI Context File Index
| File | Purpose | When to Read |
|---|---|---|
| `openspec/specs/` | Capability specs | Before proposing system changes |
