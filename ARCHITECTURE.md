# Project Architecture & Principles

This document outlines the architectural patterns and engineering principles used in the Auris Basketball App.

## Explicit Architecture (Clean Architecture)

The project follows the principles of Clean Architecture to ensure independence from frameworks, UI, and external agencies. The codebase is divided into layers with a strict dependency rule: **dependencies point inwards**.

### Layers

1.  **Presentation Layer**:
    *   Contains Flutter widgets and UI logic.
    *   Uses **Riverpod** for state management and dependency access.
    *   Utilizes `ConsumerWidget` or `ConsumerStatefulWidget` to react to state changes.
2.  **Domain Layer (Core)**:
    *   The most stable part of the application.
    *   Contains **Entities** (business objects) and **Use Cases** (business rules).
    *   Defines **Repository Interfaces** that the Data layer must implement.
3.  **Data Layer**:
    *   Implements the Repository interfaces.
    *   Contains **Data Sources** (Firebase, Local DB, APIs).
    *   Handles data mapping (Models to Entities).

## Modularity & Decoupling

The app is organized by **Features** rather than by technical types (e.g., all controllers in one folder). This increases maintainability and allows teams to work on different features independently.

*   `lib/features/<feature_name>/`
    *   `presentation/`
    *   `domain/`
    *   `data/`

## SOLID Principles

We adhere to SOLID principles to create a robust and scalable system:
*   **Single Responsibility**: Each class/module has one reason to change.
*   **Open/Closed**: Software entities are open for extension but closed for modification.
*   **Liskov Substitution**: Subtypes must be substitutable for their base types.
*   **Interface Segregation**: Clients should not be forced to depend on methods they do not use.
*   **Dependency Inversion**: Depend on abstractions, not concretions.

## Dependency Injection (DI)

We use `get_it` and `injectable` for dependency injection. This allows us to:
*   Decouple classes from their dependencies.
*   Easily swap implementations (e.g., Mock vs. Production repositories).
*   Improve testability by injecting mock dependencies.

## Data Flow

1.  **UI** calls a method on the **State Management** unit.
2.  **State Management** executes a **Use Case**.
3.  **Use Case** calls a **Repository**.
4.  **Repository** fetches data from a **Data Source**.
5.  Data flows back up, being mapped to Entities and eventually to UI State.
