# Rotation Tracker iOS MVP Product Spec

## Problem
Repeated use of the same area for injections and wearable devices can cause pain, inaccurate readings, and poor insulin absorption. Families and patients need a simple visual way to rotate consistently.

## Users
1. **Primary user:** Person living with diabetes.
2. **Secondary user:** Parent/caregiver tracking for a child.

## MVP Features

### 1) Profile Management
- Create profile with:
  - Name
  - Role (`self`, `caregiver`)
  - Optional child/patient display name

### 2) Device-Specific Body Charts
Create separate charts for:
- Injection
- CGM
- Port
- Pump

Each chart supports front/back regions (arms, abdomen quadrants, thighs, upper buttocks).

### 3) Site Logging
When user taps a body region:
- Save timestamped log entry
- Save optional note text
- Save optional issue flags:
  - pain
  - inaccurate reading
  - movement irritation
  - adhesion failure
  - bruising

### 4) Rotation Guidance
- Show **days since last use** per region/device.
- Show **risk indicator**:
  - Green = safe rotation gap
  - Yellow = caution
  - Red = too recent / overused

### 5) History
- Chronological history list filtered by profile and device.

### 6) Local Persistence (MVP)
- Save all data in local JSON for quick iteration.

## Out of scope (post-MVP)
- Cloud sync
- Clinical sharing/export
- Notifications/reminders
- Image-based custom body maps
- Full accessibility/localization pass

## Suggested 2-Week MVP Plan
- **Day 1-2:** Data models + storage service
- **Day 3-5:** Body chart view + site logging flow
- **Day 6-7:** Device tabs + risk indicators
- **Day 8-9:** History + profile switching
- **Day 10:** QA and pilot feedback
