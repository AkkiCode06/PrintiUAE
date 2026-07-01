# Printi UAE

Fast, private document printing and delivery for Dubai. Upload a document, we print it and deliver it — without ever seeing the file's contents ourselves.

## What it does

- **Document upload:** pick a document to print, entirely on-device before handoff
- **Privacy first:** documents are never inspected by the service — see `PrivacyManager.swift`
- **Delivery:** validates a Dubai delivery address and confirms serviceable areas (`LocationVerificationManager.swift`)
- **Checkout:** Apple Pay checkout via PassKit
- Currently scoped to select areas in Dubai

## Architecture

SwiftUI iOS app:
- `ContentView.swift` — landing screen with feature highlights and entry point
- `DocumentUploadView.swift` — document selection/upload flow
- `LocationVerificationManager.swift` — delivery-area validation
- `CheckoutView.swift` — address entry + Apple Pay checkout
- `PrivacyManager.swift` — enforces the no-document-inspection guarantee
- `Theme.swift` — shared styling (gold/dark theme)
