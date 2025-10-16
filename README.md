# LYQX Store - Flutter Test Task

LYQX Store is a sample e-commerce Flutter application built as a test task. The app fetches products from a fake endpoint, displays product details, manages a local cart and wishlist, handles user authentication, and maintains user login state.

---

## Features

### Authentication
- Login using username and password (Fake Store API)  
- Show/hide password functionality  
- Form validation  
- Persistent login using **SharedPreferences**  
- Logout clears the saved auth token  

### Product Listing
- Fetch products from `https://fakestoreapi.com/products`  
- Display product name, image, price, and rating  

### Product Details
- Show full product description  
- Display category, rating, and reviews  
- Add-to-cart functionality  

### Cart Management
- Add/remove products to/from the cart  
- Increment and decrement product quantity  
- Display total price of items in the cart  

### Wishlist (Optional Task)
- Add/remove products to/from the wishlist  
- View all wishlist items  
- Persistent storage using **SharedPreferences**  

---

## Tech Stack & Packages
- **flutter_bloc**: ^9.1.1 – State management using the BLoC pattern  
- **shared_preferences**: ^2.5.3 – Persistent key-value storage  
- **dio**: ^5.9.0 – HTTP client for API requests  
- **get_it**: ^8.2.0 – Dependency injection  
- **injectable**: ^2.5.2 – Code generation for DI  
- **go_router**: ^16.2.4 – Routing and navigation  
- **flutter_svg**: ^2.2.1 – Render SVG images  

---

## API

- **Login:** `POST https://fakestoreapi.com/users`  
- **Fetch Products:** `GET https://fakestoreapi.com/products`  

**Login Credentials for Testing:**  
```json
{
  "email": "john@gmail.com",
  "username": "johnd",
  "password": "m38rmF$"
}
