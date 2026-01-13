# GeoGrub
*A Location-Aware Offline Recipe Discovery App*


## Project Overview

GeoGrub is an iOS application designed to help users discover recipes in a simple, engaging, and offline-friendly way. The app combines **location awareness**, **persistent storage**, and **interactive UI features** to personalize recipe discovery without relying on external APIs.

The core goal of GeoGrub is to provide meaningful recipe suggestions based on a user’s geographic region, while also allowing exploration through random discovery and favorites management.

---

## Key Features

- **Offline Recipe Access**  
  All recipes are stored locally using Core Data, allowing the app to function without an internet connection.

- **Location-Based Recipe Filtering**  
  Uses Core Location to filter and display recipes relevant to the user’s current region.

- **Shuffle Recipe Discovery**  
  Users can discover new recipes by tapping the shuffle option or by shaking the device.

- **Favorites Management**  
  Recipes can be marked as favorites and are persistently stored for later access.

- **Nutritional Insights**  
  Each recipe includes a macronutrient breakdown visualized using Swift Charts.

- **Clean and Modular UI**  
  Built using SwiftUI with reusable components and clear navigation flow.



## App Flow

1. **Home Screen**
   - Shuffle Recipe
   - Location-Based Recipes
   - Favorites

2. **All Recipes View**
   - Displays the complete offline recipe dataset

3. **My Recipes View**
   - Filters recipes based on user location
   - Handles location permission requests gracefully

4. **Recipe Detail View**
   - Shows ingredients, preparation steps, and macro charts
   - Allows users to favorite or unfavorite recipes



## Technologies Used

- **SwiftUI** – UI development
- **Core Data** – Offline persistent storage
- **Core Location** – Region-based filtering
- **Swift Charts** – Nutritional visualization
- **Core Motion** – Shake-to-shuffle interaction
- **Xcode 15.3**
- **iOS 17.0 Deployment Target**



## Testing Environment

- **Devices Tested**
  - iPhone 14 (Physical Device, iOS 17.4)
  - iPhone SE (3rd Generation Simulator)

- No custom build flags were required  
- The project uses the default SwiftUI App lifecycle with Core Data enabled.



## Project Structure (High Level)

- `HomeView.swift` – Main navigation hub  
- `AllRecipesListView.swift` – Displays all offline recipes  
- `MyRecipesView.swift` – Location-filtered recipes  
- `RecipeDetailView.swift` – Detailed recipe view with charts  
- `RandomRecipeView.swift` – Shuffle and shake logic  
- `LocationPermissionView.swift` – Location access handling  
- `CoreDataStack.swift / Persistence.swift` – Data storage  
- `LocationManager.swift` – Core Location handling  
- `ShakeDetector.swift` – Motion-based interaction  



## Work in Progress / Future Enhancements

- UI polish (icons, spacing, animations)
- Expanded recipe dataset
- Enhanced location-based personalization
- Additional nutrition insights and visualizations
- Accessibility improvements


