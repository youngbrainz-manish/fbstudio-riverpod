
# Project Blueprint

## Overview

This document outlines the design, features, and implementation of a Flutter application. It serves as a comprehensive guide for developers, designers, and stakeholders, ensuring a shared understanding of the project's goals and current state.

## Project Structure

The project follows a feature-first organizational structure to ensure clarity, scalability, and ease of maintenance. The main directories are:

*   **`lib/ui`**: Contains all the UI-related files, including screens and widgets.
*   **`lib/models`**: Holds the data models for the application.
*   **`lib/providers`**: Manages the application's state using Riverpod providers.
*   **`lib/services`**: Includes services that interact with external APIs or data sources.
*   **`lib/main.dart`**: The main entry point of the application, responsible for initializing the app and setting up the router.

## Style and Design

The application adheres to Material Design 3 principles, with a focus on a clean, modern, and intuitive user experience. The visual design is defined by the following elements:

*   **Color Palette**: The app uses a seed color of orange for the light theme and blue for the dark theme, creating a vibrant and consistent color scheme.
*   **Typography**: The app utilizes the `google_fonts` package to implement a custom typography. The `Oswald` font is used for display and headline text, while the `Lato` font is used for body text.
*   **Iconography**: The app uses Material Icons to provide clear and intuitive visual cues for actions and navigation.

## Features

The application is structured into the following screens:

*   **Login Screen**: A clean and simple login screen with fields for email and password, a "Forgot Password?" link, and a "Sign Up" button.
*   **Sign-Up Screen**: A user-friendly sign-up screen with fields for full name, email, password, and confirm password, along with a "Sign Up" button.
*   **Dashboard Screen**: The main screen of the app, which includes a bottom navigation bar with links to the Home, News, and Settings screens.
*   **Home Screen**: A visually engaging screen with a horizontal list of quick actions and a vertical list of recent activities.
*   **News Screen**: A feature-rich news screen that displays a list of articles with images, titles, and descriptions.
*   **Settings Screen**: A screen that allows the user to switch between light, dark, and system theme modes.

## Current Task

### Refactor Project Structure

*   **Organize files**: Move all UI-related files to the `lib/ui` directory.
*   **Update imports**: Update all import statements to reflect the new file structure.
*   **Verify functionality**: Ensure that the application runs without errors after the refactoring.
