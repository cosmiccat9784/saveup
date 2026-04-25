# SaveUp iOS Source Pack

This folder contains SwiftUI source files for the iPhone app.

## How to run on a Mac (Xcode)

1. Open Xcode.
2. Create a new project: **iOS App**.
   - Product Name: `SaveUp`
   - Interface: `SwiftUI`
   - Language: `Swift`
3. Delete the default `ContentView.swift` from the new project.
4. Drag the `SaveUp/` folder from this pack into your Xcode project navigator.
   - Check **Copy items if needed**.
   - Check your app target.
5. Build and run on an iPhone simulator.

## Included features

- Create savings projects with target amount
- Circular progress ring around current total
- Add money with popup sheet
- Contribution history
- Edit and delete project
- Local persistence via `UserDefaults`
