# SmartBiz — Business and Online Shopping App

**SmartBiz** is a Flutter-based mobile application designed to provide users with a convenient online shopping experience. It allows customers to browse products, explore different categories, add products to their cart, save favorite items, and place orders. The application also includes user profile management and admin order management functionality.

## Project Information

- **Project Name:** SmartBiz
- **Platform:** Android
- **Framework:** Flutter
- **Programming Language:** Dart
- **Authentication:** Firebase Authentication
- **Development Environment:** Android Studio
- **Version Control:** Git & GitHub
- **Project Type:** Business and Online Shopping Application
- **Degree Program:** BS Computer Science
- **University:** University of Chakwal

## Features

### 1. User Authentication

- New users can create an account using their name, email, and password.
- Existing users can log in using their registered credentials.
- Firebase Authentication is used to manage user accounts.
- Forgot Password functionality allows users to reset their passwords.
- Users can securely access their accounts.

### 2. Home Dashboard

- Displays the SmartBiz home screen with a user-friendly interface.
- Browse available shopping products.
- Explore products through different categories.
- Search for products by name.
- View product images, names, and prices.
- Access the shopping cart and other app sections.

### 3. Product Browsing

- Browse products from different shopping categories.
- View products in an organized grid layout.
- Explore product information and prices.
- Search and filter products to find desired items easily.

### 4. Product Details

- Open individual products to view detailed information.
- View product images, names, and prices.
- Add products directly to the shopping cart.
- Use the Buy Now option to proceed towards checkout.

### 5. Shopping Cart

- Add selected products to the shopping cart.
- View all added products in one place.
- Check the cart item count.
- Review selected products before placing an order.
- Proceed to checkout to complete the order process.

### 6. Wishlist

- Save favorite products for later.
- View all saved products in the wishlist.
- Easily access products of interest.

### 7. Checkout and Order Placement

- Proceed to checkout from the shopping cart.
- Enter customer information, including name, phone number, city, and delivery address.
- Review order information before submission.
- Submit the order through the checkout process.
- View an order confirmation after successful submission.

### 8. My Orders

- View previously placed orders.
- Check order details.
- View available order status information.
- Keep track of shopping activities.

### 9. User Profile

- View personal account information.
- Manage profile details.
- Update available account information.
- Access account-related options.

### 10. Admin Order Management

- Admin can view customer orders.
- View order details.
- Manage customer orders.
- Update order statuses.
- Help manage the order processing workflow.

## Technologies Used

| **Technology** | **Purpose** |
|---|---|
| Flutter | Mobile application development |
| Dart | Programming language |
| Firebase Authentication | User registration and login |
| Android Studio | Development environment |
| Git | Version control |
| GitHub | Source code hosting and project collaboration |

## Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio
- Git
- Firebase project
- Android device or emulator

### Steps

1. Clone the repository:

   `git clone https://github.com/khanzaviyar566-cell/SmartBiz.git`

2. Open the project directory:

   `cd SmartBiz`

3. Install dependencies:

   `flutter pub get`

4. Configure Firebase for your own project using FlutterFire CLI.

5. Add your own Android Firebase configuration file (`google-services.json`) to the appropriate location.

6. Connect an Android device or start an emulator.

7. Run the application:

   `flutter run`

### Build APK

To generate a release APK:

`flutter build apk --release`

The APK will be generated at:

`build/app/outputs/flutter-apk/app-release.apk`

## Repository Structure

```text
SmartBiz/
├── android/
├── assets/
│   └── images/
├── ios/
├── lib/
│   ├── screens/
│   │   ├── admin_orders_screen.dart
│   │   ├── forgot_password_screen.dart
│   │   ├── home_screen.dart
│   │   ├── login_screen.dart
│   │   ├── my_orders_screen.dart
│   │   ├── product_detail_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── signup_screen.dart
│   │   ├── splash_screen.dart
│   │   └── wishlist_screen.dart
│   └── main.dart
├── web/
├── windows/
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

*Note: The repository structure above provides a simplified overview of the project.*

## Project Purpose

The purpose of SmartBiz is to provide a simple and accessible online shopping platform where customers can explore products, manage their shopping carts, save favorite items, and place orders conveniently. It also provides order management functionality to support the administration of customer orders.

## Development Team

This project was developed by:

1. **Alisha Gul**
2. **Kanwal Muskan**
3. **Shazia Kanwal**

**Degree Program:** BS Computer Science  
**University:** University of Chakwal  
**Semester:** 5th Semester

---

**Note:** SmartBiz was developed as an academic mobile application project using Flutter, Dart, and Firebase Authentication.
