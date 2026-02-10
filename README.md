# ContentHub iOS App

## Overview
ContentHub is a secure iOS application demonstrating authentication, biometric protection, token management, and API integration using MVVM architecture.

## Features

### Authentication
- Firebase Email & Password login
- Firebase ID token retrieval
- Secure token storage using Keychain

### Security
- Mandatory biometric authentication (Face ID / Touch ID)
- Authentication required on app launch and when returning from background
- Retry limit with automatic logout
- Token refresh and session validation

### Networking
- Public API integration using URLSession
- Reusable APIClient with centralized error handling
- Automatic token refresh and retry logic

### Lifecycle Handling
- App locks when entering background
- Biometric authentication required when returning to foreground

### Unit Testing
- TokenManager tests
- HomeViewModel tests
- Mock networking using dependency injection

## Architecture
The app follows MVVM architecture with dependency injection.

View → UI
ViewModel → Business logic and state
Services → Authentication, Biometric, Networking
Core → Keychain and Token handling

## Technologies Used
- Swift
- SwiftUI
- Firebase Authentication
- LocalAuthentication Framework
- URLSession
- Keychain Services
- XCTest

## Public API
https://dummyjson.com/posts

## Setup Instructions

Clone repository
git clone https://github.com/neeredhaparun/ContentHub-iOS.git

Add Firebase configuration file
GoogleService-Info.plist

Run project using Xcode

## Minimum Deployment Target
iOS 15+
