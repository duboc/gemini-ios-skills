---
name: build
description: Build the iOS project intelligently. Use when you need to compile and build the iOS app for simulator or device.
---

# Build Project

Build the iOS project for the target platform.

## Workflow

### 1. Detect Project Type
- Check for `.xcworkspace` (CocoaPods or SPM with workspace)
- Check for `.xcodeproj` (standalone project)
- Check for `Package.swift` (Swift Package)

### 2. Build Commands

#### For Workspace
```bash
xcodebuild -workspace MyApp.xcworkspace \
  -scheme MyApp \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  build
```

#### For Project
```bash
xcodebuild -project MyApp.xcodeproj \
  -scheme MyApp \
  -destination 'platform=iOS Simulator,name=iPhone 15' \
  build
```

#### For Swift Package
```bash
swift build
```

### 3. Error Handling
- Parse build errors
- Provide suggested fixes
- Reference relevant documentation

## Build Options

### Debug Build (Default)
```bash
xcodebuild -configuration Debug build
```

### Release Build
```bash
xcodebuild -configuration Release build
```

### Clean Build
```bash
xcodebuild clean build
```

## Common Issues

### Missing Simulators
```bash
# List available simulators
xcrun simctl list devices
```

### Code Signing
For simulator builds, code signing is not required. For device builds:
```bash
xcodebuild -allowProvisioningUpdates build
```
