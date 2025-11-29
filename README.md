# GraphQL Demo with Clean Architecture

This project demonstrates GraphQL integration in an iOS app using Clean Architecture principles.

## Architecture

The project follows Clean Architecture with the following layers:

### 1. **Domain Layer** (`Model/`)
- Contains domain models (entities)
- Pure Swift structs with no dependencies
- Example: `Character`

### 2. **Data Layer** (`Network/`, `GraphQL/`)
- GraphQL client implementation
- Network utilities (Reachability, Error handling)
- GraphQL queries and responses

### 3. **Repository Layer** (`Presenters/[Feature]/[Feature]Repository/`)
- Implements repository protocols
- Converts GraphQL responses to DTOs
- Handles data source abstraction

### 4. **Use Case Layer** (`Presenters/[Feature]/[Feature]UseCase/`)
- Contains business logic
- Converts DTOs to domain models
- Orchestrates repository calls

### 5. **Presentation Layer** (`Presenters/[Feature]/ViewModel/`, `Presenters/[Feature]/View/`)
- ViewModels (ObservableObject)
- SwiftUI Views
- Handles UI state and user interactions

### 6. **Coordination Layer** (`Coordinator/`)
- Dependency injection setup
- Navigation coordination
- Wire up all layers

## Project Structure

```
GraphQLDemo/
├── GraphQLDemo/
│   ├── Model/                    # Domain models
│   │   └── Character.swift
│   ├── Network/                  # Network layer
│   │   ├── GraphQLClient.swift
│   │   ├── APIErrors.swift
│   │   ├── AppEnvironment.swift
│   │   └── Reachability.swift
│   ├── GraphQL/                  # GraphQL queries
│   │   ├── Queries/
│   │   │   └── GetCharactersQuery.graphql
│   │   └── GetCharactersQuery.swift
│   ├── Presenters/               # Feature modules
│   │   └── CharacterView/
│   │       ├── CharacterListRepository/
│   │       ├── CharacterListUseCase/
│   │       ├── ViewModel/
│   │       └── View/
│   ├── Coordinator/              # Dependency injection
│   │   └── CharacterCoordinator.swift
│   ├── Utils/                    # Utilities
│   │   ├── Constants.swift
│   │   └── Alert.swift
│   └── GraphQLDemoApp.swift
```

## GraphQL Integration

The project uses a custom GraphQL client implementation that:
- Sends POST requests to GraphQL endpoints
- Handles query variables
- Parses GraphQL responses
- Provides error handling

### Current Implementation

Currently using a custom URLSession-based GraphQL client. The implementation is in `Network/GraphQLClient.swift`.

### Using Apollo iOS (Optional)

To use Apollo iOS SDK instead:

1. **Add Apollo iOS Package:**
   - In Xcode: File → Add Package Dependencies
   - URL: `https://github.com/apollographql/apollo-ios`
   - Version: Latest

2. **Install Apollo CLI:**
   ```bash
   npm install -g @apollo/rover
   ```

3. **Generate Code:**
   ```bash
   apollo-ios-cli generate
   ```

4. **Update GraphQLClient.swift** to use Apollo's `ApolloClient` instead of the custom implementation.

## GraphQL Endpoint

The project is currently configured to use the Rick and Morty GraphQL API:
- Endpoint: `https://rickandmortyapi.com/graphql`

To change the endpoint, update the `baseURL` in `GraphQLClient.swift`.

## Features

- ✅ Clean Architecture implementation
- ✅ GraphQL query support
- ✅ Error handling
- ✅ Network reachability check
- ✅ SwiftUI views with async/await
- ✅ Dependency injection via Coordinator pattern
- ✅ Loading and empty states

## Usage

The app displays a list of characters from the Rick and Morty API. The architecture allows easy extension to add:
- More GraphQL queries
- Mutations
- Subscriptions
- Additional features

## Dependencies

Currently, the project has no external dependencies. All GraphQL functionality is implemented using native Swift and URLSession.

To add Apollo iOS:
- Add via Swift Package Manager: `https://github.com/apollographql/apollo-ios`

