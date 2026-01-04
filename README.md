# SketchDuel - iOS Drawing App

**Course:** Building SketchDuel with SwiftUI & PencilKit  
**Module 1, Lesson 1:** Project Setup & Architecture  
**Status:** Starter Project ✨

## 📱 What is SketchDuel?

SketchDuel is a clean, functional iOS drawing app built with SwiftUI and PencilKit. This Solo Mode MVP lets users create artwork using various drawing tools, colors, and undo functionality.

## 🎯 MVP Requirements

- ✅ **Canvas Access** - Open blank canvas immediately
- ✅ **Tool Variety** - Pen, pencil, marker, and eraser
- ✅ **Color Selection** - Color picker for artwork
- ✅ **Undo** - Easy mistake correction

## 🏗️ Project Architecture

This project uses **MVVM (Model-View-ViewModel)** architecture:

```
┌─────────────────────────┐
│    VIEW LAYER           │
│  ContentView            │
│  CanvasView             │
│  ToolbarView            │
└────────┬────────────────┘
         │ @StateObject
┌────────▼────────────────┐
│   VIEWMODEL LAYER       │
│  DrawingViewModel       │
└────────┬────────────────┘
         │ Uses
┌────────▼────────────────┐
│    MODEL LAYER          │
│  ToolType               │
│  PKDrawing (PencilKit)  │
└─────────────────────────┘
```

## 📂 Project Structure

```
SketchDuel/
├── App/
│   ├── SketchDuelApp.swift          # App entry point
│   └── ContentView.swift            # Main view container
├── Models/
│   └── ToolType.swift               # Drawing tool definitions
├── ViewModels/
│   └── DrawingViewModel.swift       # Drawing state manager
├── Views/
│   ├── CanvasView.swift            # Drawing canvas (PencilKit)
│   └── ToolbarView.swift           # Tools & color picker
├── Utilities/
│   └── Extensions/
│       └── Color+Presets.swift     # Color helpers
└── Resources/
    └── Assets.xcassets             # Images & colors
```

## 🚀 Getting Started

### Prerequisites

- **Xcode 15.0+** (requires macOS Sonoma or later)
- **iOS 17.0+** deployment target
- **Basic Swift & SwiftUI knowledge**

### Installation

1. **Clone or download** this project
2. **Open** `SketchDuel.xcodeproj` in Xcode
3. **Select your target device** (iPhone simulator or physical device)
4. **Press** `Cmd+R` to build and run

### First Run

When you first run the app, you'll see a placeholder screen with the SketchDuel logo. This is expected! We'll build the functionality lesson by lesson.

## 📚 Lesson Progress

### ✅ Lesson 1: Project Setup & Architecture (Complete)
- [x] Created project structure
- [x] Set up MVVM architecture
- [x] Defined ToolType model
- [x] Created placeholder views

### 🔄 Lesson 2: SwiftUI Fundamentals (Coming Next)
- [ ] Implement DrawingViewModel
- [ ] Add @Published properties
- [ ] Connect views to ViewModel

### 📋 Lesson 3: PencilKit Integration
- [ ] Wrap PKCanvasView in SwiftUI
- [ ] Handle drawing callbacks
- [ ] Set up tool picker

## 🧰 What's Included

### Models
- **ToolType.swift** - Enum defining pen, pencil, marker, eraser

### ViewModels  
- **DrawingViewModel.swift** - Placeholder for state management (to be implemented)

### Views
- **ContentView.swift** - Main app container (placeholder)
- **CanvasView.swift** - Drawing area (placeholder)
- **ToolbarView.swift** - Tools and colors (placeholder)

### Utilities
- **Color+Presets.swift** - Predefined color palette for drawing

## 🎓 Learning Objectives

By completing this course, you will:

1. Master PencilKit integration in SwiftUI
2. Understand MVVM architecture patterns
3. Build reusable UI components
4. Handle complex state management
5. Use AI tools to accelerate development
6. Create a foundation for feature expansion

## 🔧 Development Tips

### Running on Simulator
- PencilKit works in the simulator, but best tested on device
- Use trackpad or mouse for drawing in simulator
- Apple Pencil only works on real iPads

### Testing on Device
1. Connect your iPhone/iPad via cable
2. Select device in Xcode's target dropdown
3. Trust the developer certificate on device
4. Run the app

### Code Organization
- Keep one view per file (mostly)
- Group related functionality together
- Use descriptive naming
- Add comments for complex logic

## 🐛 Troubleshooting

### Build Errors
**Problem:** "No such module 'PencilKit'"  
**Solution:** PencilKit is iOS-only. Make sure iOS deployment target is 14.0+

**Problem:** Preview crashes  
**Solution:** Clean build folder (Cmd+Shift+K) and rebuild

### Runtime Issues
**Problem:** App shows placeholder screen  
**Solution:** Expected! We build functionality in upcoming lessons

**Problem:** Canvas not responding  
**Solution:** We'll implement this in Lesson 3-4

## 🤖 Using AI for Development

Throughout this course, we demonstrate how to use AI tools like Claude or ChatGPT to:

- Validate architectural decisions
- Generate boilerplate code
- Debug issues
- Explore implementation options

**Sample Prompts:**
```
"Review this MVVM setup for a SwiftUI app. What could be improved?"

"How do I bridge PencilKit (UIKit) into SwiftUI using UIViewRepresentable?"

"What are potential memory issues with large PKDrawing objects?"
```

## 📖 Resources

### Official Documentation
- [SwiftUI](https://developer.apple.com/documentation/swiftui)
- [PencilKit](https://developer.apple.com/documentation/pencilkit)
- [MVVM Pattern](https://www.hackingwithswift.com/books/ios-swiftui)

### Tools
- [SF Symbols](https://developer.apple.com/sf-symbols/) - Icon library
- [Claude AI](https://claude.ai) - AI development assistant
- [Xcode](https://developer.apple.com/xcode/) - iOS IDE

## 🗺️ Course Roadmap

### Phase 1: Solo Mode MVP (This Course)
- Drawing canvas with PencilKit
- Tool selection (pen, pencil, marker, eraser)
- Color picker
- Undo functionality

### Phase 2: Persistence (Future)
- Save/load drawings
- Gallery view
- Drawing metadata

### Phase 3: Multiplayer (Future)
- Pass-and-play mode
- Turn timer
- Round management

### Phase 4: AI Features (Future)
- AI squiggle generator
- Drawing suggestions
- Style transfer

## 💬 Getting Help

### Questions?
- Check the course discussion forum
- Review the lesson videos
- Use the exercise challenges
- Ask AI for clarification (then verify with instructor)

### Found a Bug?
- Check if it's addressed in upcoming lessons
- Review the troubleshooting section
- Post in the course forum with:
  - Xcode version
  - iOS version
  - Error message or screenshot
  - Steps to reproduce

## 📜 License

This project is created for educational purposes as part of the "Building SketchDuel" course.

## 🙏 Acknowledgments

- Apple's PencilKit framework
- SwiftUI community
- Course students and beta testers

---

**Next Steps:**
1. ✅ Run the starter project
2. ✅ Explore the code structure
3. ✅ Complete Lesson 1 exercises
4. 🔄 Move on to Lesson 2: SwiftUI Fundamentals

**Happy Coding! 🎨✨**