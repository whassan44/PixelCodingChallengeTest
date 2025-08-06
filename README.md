# PixelCodingChallengeTest

This project is a UIKit-based iOS application built for the **Pixel Coding Challenge**. It demonstrates fetching a list of Stackoverflow users using the [StackOverflow Users](https://api.stackexchange.com/2.2/users) and implement follow/unfollow functionality locally.

---

## Architecture

The project is structured using **Clean Architecture** with the **MVVM-C** (Model-View-ViewModel-Coordinator) pattern. Key layers:

- **Domain Layer** – Mapping DTOs to domain objects, reason to handle data from multiple sources
- **Data Layer** – DTOs, API services, and repository implementation
- **Presentation Layer** – UIKit views and view models

---

## Features

- Fetch list of Stackoverflow users
- Implement follow/unfollow functionality
- Loading of thumbnail image in background thread without blocking UI, also cache image to reuse 
- Error handling 

---

## Test Coverage

✅ **Unit test coverage** for:

- View models  
- Use cases 
- Repositories 
- DTO -> Domain mapping  
- API Requests
- Extensions
- Wrappers

Mock-based testing ensures isolated, fast, and deterministic tests.

---

## UI Design

The UI is intentionally **minimal and clean** to focus on architecture and functionality. However, it is structured to be easily extendable for:

- Pagination
- Pull to refresh
- Skeleton loading views
- Accessibility support

---

## Assumptions

- Used userdefaults for follow/unfollow user ids as focus was on first 20 users. This can be moved to file storage or database in case we need full pagination etc
- Image caching with resizing (optimised storage) to avoid too many network calls and smooth user interface 
- For follow/unfollow only update required row 

---

## Getting Started

1. Clone the repo
2. Open `.xcodeproj`
3. Run the app on iOS Simulator or device

OS support:   
📱 iOS 16+

---

