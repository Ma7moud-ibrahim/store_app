# 🛍️ App Store

A Flutter e-commerce app that shows a full shopping flow: phone sign-in, user profile, product browsing by category, search, and a shopping cart.

## ✨ Features

### 🔐 Authentication & Registration
- Phone number authentication with Firebase Authentication.
- OTP verification.
- New user registration flow.

### 👤 User Profile
- Create and edit the user profile.
- Pick a profile picture from the camera or gallery.
- Show the saved user information.

### 🛒 E-Commerce
- Browse products fetched from a REST API.
- Product categories.
- Search for products.
- View product details.
- Add products to the cart and manage cart items.
- Add and update products.

### 🎨 UI & UX
- Reusable custom widgets.
- Form validation and loading states.
- Bottom navigation bar.

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter / Dart** | Cross-platform mobile development |
| **Firebase Authentication** | Phone and OTP sign-in |
| **Cloud Firestore** | User data storage |
| **HTTP** | REST API communication |
| **Image Picker** | Camera and gallery image selection |
| **Pinput / Country Picker** | OTP input and country selection |

---

## 📱 Screenshots

### Authentication & Registration

<table>
  <tr>
    <td align="center">
      <img width="150" alt="Country" src="https://github.com/user-attachments/assets/d7a5ce7d-fdf1-4b07-8787-ebe2cd780edf" /><br/>
      <sub><b>Country</b></sub>
    </td>
    <td align="center">
      <img width="150" alt="Registration" src="https://github.com/user-attachments/assets/3f5713e6-c87f-4d09-a1fd-0b4a244f52c7" /><br/>
      <sub><b>Registration</b></sub>
    </td>
    <td align="center">
      <img width="150" alt="Password" src="https://github.com/user-attachments/assets/169c8aef-11da-46ec-82dd-4cdc2002a78d" /><br/>
      <sub><b>Password</b></sub>
    </td>
    <td align="center">
      <img width="150" alt="Image Picker" src="https://github.com/user-attachments/assets/e01a7460-86b4-4ce7-9491-7c3b297afdeb" /><br/>
      <sub><b>Image Picker</b></sub>
    </td>
  </tr>
</table>

### Products & Shopping

<table>
  <tr>
    <td align="center">
      <img width="150" alt="Product Details" src="https://github.com/user-attachments/assets/62d608d2-36c2-4f31-baf9-7f9e27d4c675" /><br/>
      <sub><b>Product Details</b></sub>
    </td>
    <td align="center">
      <img width="150" alt="Cart" src="https://github.com/user-attachments/assets/a1a58dec-e86c-4008-b1ac-cb7a1334f828" /><br/>
      <sub><b>Cart</b></sub>
    </td>
    <td align="center">
      <img width="150" alt="Profile" src="https://github.com/user-attachments/assets/47d92354-e969-4acd-b61f-c6bc16c5fdf3" /><br/>
      <sub><b>Profile</b></sub>
    </td>
  </tr>
</table>

---

## 🏗️ Project Structure

```text
lib/
├── assets/images/
├── helper/
├── models/
├── screens/
├── services/
├── widget/
└── main.dart
```

---

## ▶️ Getting Started

```bash
flutter pub get
flutter run
```
