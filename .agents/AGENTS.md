# Comnecter Project Rules

These rules apply specifically to the `comnecter` flutter project. Always follow them carefully when writing or modifying UI and code.

## 1. UI and Styling
- **Colors & Theme:** NEVER hardcode colors or use raw `Color(0xFF...)` values in UI screens. ALWAYS use colors defined in `lib/core/theme/app_colors.dart`.
- **Text Styles:** Use the typography defined in the `AppTheme` or `Theme.of(context).textTheme`.

## 2. Localization and Strings
- **App Strings:** NEVER hardcode text strings in the UI. 
- ALWAYS define new strings in `lib/core/utils/app_strings.dart` first.
- Only use the defined constants from `AppStrings` class in your widgets and controllers.

## 3. Design Implementation
- **Figma Accuracy:** When a Figma URL or design is provided, the UI implementation MUST match the design exactly (pixel-perfect layouts, spacing, sizes, and fonts), while still respecting the project's styling and localization rules.

## 4. Routing
- **Always Connect Routes:** Whenever you create a new screen or module (e.g., signup, verify_phone, dashboard), you MUST immediately configure its routing.
- Add the route path in `lib/routes/app_routes.dart`.
- Add the `GetPage` definition in `lib/routes/app_pages.dart`.
