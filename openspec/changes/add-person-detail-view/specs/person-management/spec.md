## ADDED Requirements

### Requirement: Person Detail View
The application SHALL allow users to view detailed information for a specific Person.

#### Scenario: View Details
- **WHEN** the user selects a person from the list
- **THEN** they are presented with a view showing:
    - Name
    - Age
    - Date Created (formatted)

## MODIFIED Requirements

### Requirement: List People
The application SHALL display a list of all saved Person objects and allow selection for details.

#### Scenario: Display List
- **WHEN** the user opens the app
- **THEN** they see a list of people with their name and age.
- **AND** they can tap an item to see details.
