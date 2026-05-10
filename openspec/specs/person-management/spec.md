# Capability: Person Management

## Requirements

### Requirement: List People
The application SHALL display a list of all saved Person objects.

#### Scenario: Display List
- **WHEN** the user opens the app
- **THEN** they see a list of people with their name and age.

### Requirement: Add Person
The application SHALL allow users to add a new Person.

#### Scenario: Success
- **WHEN** the user fills in name and age and clicks save
- **THEN** the new Person is added to the list and persisted.
