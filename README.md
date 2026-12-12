# Store App

A Flutter e-commerce app: sign in with a phone number and a one-time code, browse a product catalog loaded from a REST API, edit product data, keep a cart, and manage a profile. Built with plain Flutter and Firebase Authentication, it walks through the pieces a shopping app needs end to end.

## Features

### Authentication

- Phone number sign-in with Firebase Authentication.
- Country picker that sets the dialing code for the number.
- One-time code entry on a six-digit input, including the code the device retrieves automatically.
- First-time flow that asks for a name and a profile picture before the shop opens.

### Catalog

- Product feed on the home tab, loaded from a REST API.
- Search field that filters the feed by product title as you type.
- Second product grid on the category tab.
- Product details screen with image, price, category, description and an add-to-cart action.
- Edit form that opens with the current product values and sends the change back to the API.
- Loading, error and empty states on every list.

### Cart

- Add to cart from the product details screen.
- Bag tab listing every item with its picture, title, category and price.
- Quantity controls that increment, decrement, and remove the item when it reaches zero.

### Profile

- Profile tab with the saved name, phone number and picture.
- Edit profile screen for name, phone, password and picture.
- Avatar picker that takes a photo from the camera or picks one from the gallery, shared by registration and edit.
- Menu entries for address, orders, wishlist, support and log out.

### Foundations

- Every screen is a `StatefulWidget` with a static route id, and all routes are declared in one map in `main.dart`.
- Reusable widgets for buttons, text fields, product cards, the bag row, the phone field and the avatar picker.
- Form validation, a progress overlay during network calls, and snackbar feedback on failure.
- A single `Api` helper for GET, POST and PUT, with bearer-token support and status-code handling.

## Tech Stack

| Layer | Choice |
| --- | --- |
| Framework | Flutter, Material widgets, Dart SDK 3.11.1 or newer |
| Authentication | `firebase_auth` phone sign-in, `pinput` for the code, `country_picker` for the dialing code |
| Networking | `http`, wrapped by `lib/helper/api.dart` |
| Product data | [dummyjson.com](https://dummyjson.com) REST API (`GET /products`, `PUT /products/{id}`) |
| Media | `image_picker` for the camera and gallery |
| UI extras | `modal_progress_hud_nsn` for the progress overlay, `font_awesome_flutter` for icons |
| Linting | `flutter_lints` |

## Screenshots

| Country | Registration | Password | Verification |
|:-:|:-:|:-:|:-:|
| <img src="https://github.com/user-attachments/assets/d7a5ce7d-fdf1-4b07-8787-ebe2cd780edf" width="200" alt="Country"> | <img src="https://github.com/user-attachments/assets/3f5713e6-c87f-4d09-a1fd-0b4a244f52c7" width="200" alt="Registration"> | <img src="https://github.com/user-attachments/assets/169c8aef-11da-46ec-82dd-4cdc2002a78d" width="200" alt="Password"> | <img src="https://github.com/user-attachments/assets/e01a7460-86b4-4ce7-9491-7c3b297afdeb" width="200" alt="Verification"> |

| Home | Update product | Bag |
|:-:|:-:|:-:|
| <img src="https://github.com/user-attachments/assets/62d608d2-36c2-4f31-baf9-7f9e27d4c675" width="200" alt="Home"> | <img src="https://github.com/user-attachments/assets/a1a58dec-e86c-4008-b1ac-cb7a1334f828" width="200" alt="Update product"> | <img src="https://github.com/user-attachments/assets/47d92354-e969-4acd-b61f-c6bc16c5fdf3" width="200" alt="Bag"> |

## Project Structure

```
lib/
├── main.dart                       # Entry point, Firebase init, named route table
├── firebase_options.dart           # Generated Firebase configuration
├── assets/
│   └── images/                     # Illustrations used on the auth screens
├── helper/
│   └── api.dart                    # GET / POST / PUT wrapper with status handling
├── models/
│   ├── product_model.dart          # Product and rating models, tolerant JSON parsing
│   ├── cart_model.dart             # CartItem: a product plus a quantity
│   └── user_profile.dart           # Static holder for name, phone, password, picture
├── screens/
│   ├── login_page.dart             # Phone number entry
│   ├── login_page_verfection.dart  # One-time code entry
│   ├── register_page.dart          # Name and picture for a new number
│   ├── register_page_password.dart # Password step, not reached from the flow yet
│   ├── bottom_navigation_bar.dart  # Home / Category / Bag / Profile shell
│   ├── home_page.dart              # Product feed and search
│   ├── category_page.dart          # Second product grid
│   ├── product_details.dart        # Product details and add to cart
│   ├── ubdate_product_page.dart    # Edit product form
│   ├── bag_page.dart               # Cart list and quantity controls
│   ├── profile_page.dart           # Profile summary and menu
│   └── edit_profile_page.dart      # Edit profile form
├── services/                       # One class per API call
└── widget/                         # Reusable UI pieces
```

## How It Fits Together

- **Navigation.** Each screen exposes a `static` route id, and `main.dart` maps every id to its screen. The app starts on the login page and moves to the tab shell once the phone number is verified.
- **Data access.** Screens never call `http` directly. A screen holds a `Future` from a service class in `lib/services/`, and `helper/api.dart` makes the request and throws on any non-2xx status.
- **Models.** `ProductModel.fromJson` accepts either numeric or string values for price and rating, and falls back from `image` to `thumbnail` to `images[0]`, so one model reads the API responses without extra mapping code.
- **State.** Screens use `setState`. Two static holders carry data across screens: `CartService.cartItems` for the cart and `UserProfile` for the signed-in user. Nothing is written to disk or to a database yet, so both reset when the app restarts.

## Getting Started

### Requirements

- Flutter SDK 3.11.1 or newer (`flutter --version`).
- An Android or iOS device or emulator with Google Play services, which phone sign-in needs.
- A Firebase project with the Phone sign-in provider enabled.

### Setup

1. Fetch the packages:

   ```bash
   flutter pub get
   ```

2. Connect your own Firebase project. The repository ships the author's configuration, so a fresh clone needs its own:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

   This regenerates `lib/firebase_options.dart` and `android/app/google-services.json`. In the Firebase console, enable Authentication → Phone, and add your Android SHA-1 fingerprint so the device can receive codes.

3. Run the app:

   ```bash
   flutter run
   ```

The app initializes Firebase at startup, so it needs a valid configuration to launch. The product endpoints need no API key.

### Checks

```bash
flutter analyze
```

## Roadmap

<!-- Add new planned work as rows below, keeping the Area column to the groups above. -->

| Area | Planned |
| --- | --- |
| Cart | Checkout flow with an order total |
| Cart | Persist the cart between launches |
| Catalog | Pagination and server-side search instead of filtering the loaded list |
| Catalog | A create-product screen for the existing `AddProduct` service |
| Profile | Store the profile in Firestore, which is already a dependency but not used yet |
| Authentication | Real sign-out in place of the current log out entry |
| State | Move cart and profile state out of static fields into shared state |
| Testing | Widget tests for the main flows, replacing the Flutter template test |
