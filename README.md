# Emmit-App MVP (iOS)

This repository now contains a **SwiftUI MVP scaffold** for an iOS app that helps:

- People managing diabetes themselves.
- Parents/caregivers managing diabetes for a child.

## Core MVP Goal
Provide a body-map workflow to rotate sites and reduce overuse by tracking:

1. **Insulin injection sites**
2. **CGM sensor locations**
3. **Port/infusion set locations**
4. **Pump attachment locations**

The app records placement history, highlights recently used regions, and allows notes for pain, inaccuracy, movement-related issues, or adhesion concerns.

## What is included

- Product requirements and roadmap in `ios-mvp/ProductSpec.md`
- SwiftUI app skeleton in `ios-mvp/RotationTracker/`
  - Patient profiles (self/child)
  - Device-specific body charts
  - Region-level notes and issue tags
  - Rotation risk score for each body region
  - Local JSON persistence (MVP level)

## Next steps to run in Xcode

1. Create a new iOS App project called `RotationTracker` in Xcode.
2. Replace generated source files with files in `ios-mvp/RotationTracker`.
3. Set deployment target to iOS 17+.
4. Build and run on simulator/device.

## Compliance and safety notes

- This MVP is for **tracking and habit support**, not medical diagnosis.
- Add HIPAA/privacy review and secure storage before production launch.
