# SaveUp

SaveUp is a savings-goal app concept with two implementations in this repository:

1. **iPhone app source (SwiftUI)** for Xcode/macOS
2. **Web demo** that runs immediately on Ubuntu in a browser

The goal is to keep the same core flow across both versions:

- Create a savings project
- Set a target amount
- Add money through a popup/modal
- Show total saved in the center
- Show progress around the total with a circular progress visual
- Track contribution history

---

## Repository Layout

```text
saveup/
├── iOS-Sources/
│   ├── README_XCODE.md
│   └── SaveUp/
│       ├── SaveUpApp.swift
│       ├── Models/
│       │   ├── Project.swift
│       │   └── Contribution.swift
│       ├── Services/
│       │   └── PersistenceManager.swift
│       ├── ViewModels/
│       │   └── ProjectsViewModel.swift
│       └── Views/
│           ├── ProjectsListView.swift
│           ├── ProjectDetailView.swift
│           ├── AddProjectView.swift
│           ├── AddMoneyView.swift
│           ├── EditProjectView.swift
│           └── CircularProgressView.swift
├── web/
│   ├── index.html
│   ├── styles.css
│   ├── app.js
│   ├── run-web.sh
│   └── README_WEB.md
└── START_HERE.txt
```

---

## Features

### Savings Projects
- Create multiple projects (example: "New Phone", "Vacation", "Laptop")
- Set a target amount per project
- View project progress percentage

### Add Money Flow
- Open an add-money popup/modal
- Enter contribution amount
- Instantly update project total
- Instantly update circular progress

### Progress UI
- **Main total** shown in the center
- **Circular progress ring** around total
- Progress is clamped at 100% once target is reached

### Contribution History
- Every added amount is recorded
- Recent contributions are displayed per project

### Project Management
- Edit project name and target amount
- Delete projects with confirmation

### Local Persistence
- iOS version: `UserDefaults` + Codable JSON
- Web version: `localStorage`

---

## Version 1: iPhone App (SwiftUI)

Path: `iOS-Sources/`

This is the actual native iOS app source code.

### Requirements
- macOS
- Xcode (latest stable recommended)
- iOS simulator or physical iPhone

### Run Steps
1. Open Xcode
2. Create a new **iOS App** project named `SaveUp` (SwiftUI + Swift)
3. Remove default starter files (like `ContentView.swift`)
4. Drag `iOS-Sources/SaveUp/` files into your Xcode project
5. Ensure files are added to the app target
6. Build and run

Detailed setup guide: `iOS-Sources/README_XCODE.md`

---

## Version 2: Ubuntu Browser Demo

Path: `web/`

This version is for quick testing on Ubuntu (or any OS with a browser).

### Quick Start

```bash
cd web
./run-web.sh
```

Then open:

`http://localhost:8080`

Alternative: double-click `web/index.html`.

Detailed web instructions: `web/README_WEB.md`

---

## Data Model

### Project
- `id` (UUID/string)
- `name`
- `targetAmount`
- `currentAmount`
- `createdAt`

### Contribution
- `id`
- `projectId` (linked to project)
- `amount`
- `date`

---

## Architecture Notes

### iOS
- **SwiftUI** for UI
- **MVVM-style flow** (`ProjectsViewModel`)
- Persistence in a small dedicated service (`PersistenceManager`)

### Web
- Single-page app using plain HTML/CSS/JavaScript
- State kept in-memory + persisted to `localStorage`

---

## Important Platform Note

`SwiftUI` is an Apple UI framework and does **not** compile on Linux Swift runtimes.

That is why this repo includes:
- native iPhone SwiftUI source (for Xcode)
- browser demo (for Ubuntu testing)

---

## Suggested Next Improvements

- Multi-currency support
- Optional project icons/colors
- Sorting/filtering projects
- Goal deadline and reminders
- Export/import backup data
- Unit tests for view model and persistence

---

## License

No license file is currently included. Add one (for example MIT) if you plan to distribute or accept contributions publicly.
