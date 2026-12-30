# Sitemap & Severe Weather Alert User Flow

## 1. App Sitemap

```mermaid
flowchart TD
    Root["WeatherLog App"]

    Root --> Home["Home / Active Alerts"]
    Root --> Log["Log Alert"]
    Root --> Guide["Safety Guidance"]
    Root --> Checklist["Readiness Checklist"]
    Root --> History["Alert History & Settings"]

    Home --> AlertBanner["Incoming Alert Banner"]
    Home --> CurrentConditions["Current Local Conditions"]
    AlertBanner --> AlertDetail["Alert Details & Severity"]

    Log --> LogForm["New Alert Log Form"]
    Log --> LocationTag["Location & Time Stamp"]
    Log --> NotesPhoto["Notes / Impact Observations"]

    Guide --> SearchGuide["Search Guidance"]
    Guide --> Categories["Hazard Categories"]
    Categories --> Storms["Storms & Wind"]
    Categories --> Flood["Flooding"]
    Categories --> Heat["Extreme Heat / Cold"]

    Checklist --> ActiveList["Hazard-Specific Checklist"]
    Checklist --> Progress["Completion Progress"]
    Checklist --> OfflineCopy["Saved / Offline Checklist"]

    History --> PastLogs["Logged Alerts Archive"]
    History --> Preferences["Notification & Location Settings"]
```

## 2. End-to-End User Flow

```mermaid
flowchart LR
    A["Receive Severe Weather Alert\n(Push / In-App Banner)"] --> B["Open Alert Details\n(Severity, Area, Timing)"]
    B --> C{"Immediate Action\nNeeded?"}

    C -- "Yes" --> D["Search Safety Guidance\n(Hazard Type / Plain-Language Steps)"]
    C -- "Log First" --> E["Log Alert\n(Auto-fill Type, Time, Location)"]

    E --> F["Add Notes / Severity\n& Save to History"]
    F --> D

    D --> G["Review Actionable Steps\n(Shelter, Route, Utility Tips)"]
    G --> H["Open Readiness Checklist\n(Matched to Alert Type)"]
    H --> I["Check Off Completed Items\n(Supplies, Comms, Safety)"]
    I --> J{"All Critical Items\nComplete?"}

    J -- "No" --> H
    J -- "Yes" --> K["Ready State Confirmed\n(Saved Offline + Timestamp)"]
    K --> L["Monitor Updates /\nClose Out Alert in History"]

    %% Offline & Escalation Branches
    A -. "No Network" .-> O["Offline Mode\n(Cached Alerts & Saved Guides)"]
    O -. "Sync When Online" .-> E
    B -. "Life-Threatening" .-> Q["Emergency Escalation\n(Call Local Services / Share Location)"]
    Q -. "Log After Safe" .-> F
```

## 3. Flow Stage Breakdown

| Stage | Screen / Entry Point | User Action | Output / Next State |
| :--- | :--- | :--- | :--- |
| **1. Receive Alert** | Home / Push Notification | Tap the severe weather alert banner | Opens Alert Details with severity, affected area, and timing window |
| **2. Log Alert** | Log Alert (`Log Form`) | Confirm pre-filled type/location, add quick notes, tap Save | Alert is recorded in Alert History with timestamp |
| **3. Search Guidance** | Safety Guidance (`Search`) | Enter keyword or pick hazard category (flood, wind, storm, heat) | Displays plain-language, step-by-step safety guidance |
| **4. Complete Checklist** | Readiness Checklist | Work through hazard-matched checklist items and mark done | Tracks progress, confirms readiness, and stores snapshot offline |
