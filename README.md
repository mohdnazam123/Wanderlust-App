# 🏡 WanderLust — AI-Powered Property Rental Platform

[![Live Demo](https://img.shields.io/badge/Live%20Demo-Online-brightgreen?style=for-the-badge&logo=render)](https://wanderlust-app-cmdu.onrender.com/listings)
[![Node.js](https://img.shields.io/badge/Node.js-Backend-339933?style=for-the-badge&logo=node.js&logoColor=white)](https://nodejs.org)
[![MongoDB](https://img.shields.io/badge/MongoDB-Database-47A248?style=for-the-badge&logo=mongodb&logoColor=white)](https://mongodb.com)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES6+-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)](https://developer.mozilla.org/en-US/docs/Web/JavaScript)

> A full-stack Airbnb-inspired property rental platform with AI-generated descriptions, real-time weather, interactive maps, and a complete booking system — built and deployed independently from scratch.

🔗 **[View Live Demo](https://wanderlust-app-cmdu.onrender.com/listings)**

---

## 📸 Preview

> *(Add screenshots here — Home page, Listing detail, Booking page)*

---

## ✨ Key Features

| Feature | Description |
|---|---|
| 🤖 **AI Descriptions** | Groq AI (LLaMA model) auto-generates property descriptions |
| 🗺️ **Interactive Maps** | Leaflet.js maps showing exact property location |
| ☁️ **Live Weather** | Real-time OpenWeatherMap widget on every listing page |
| 📅 **Booking System** | Check-in/check-out date picker with automatic price calculation |
| 🔐 **Auth & Roles** | Secure user authentication with role-based access control |
| 🌙 **Dark Mode** | Persistent dark/light mode with localStorage |
| 🔍 **Smart Search** | Filter listings by location, title, or country |
| 🖼️ **Image Uploads** | Cloud image storage via Cloudinary |
| ⭐ **Review System** | Star-rating based reviews on every listing |
| 📱 **Responsive UI** | Mobile-friendly design with Bootstrap |

---

## 🛠️ Tech Stack

### Backend
- **Node.js** + **Express.js** — RESTful server with MVC architecture
- **MongoDB** + **MongoDB Atlas** — Cloud database with Mongoose ODM
- **Passport.js** — Authentication & session management
- **Groq AI API (LLaMA 3)** — AI-generated property descriptions

### Frontend
- **EJS** — Server-side templating engine
- **Bootstrap** + custom CSS — Responsive UI
- **Leaflet.js** — Interactive property location maps
- **OpenWeatherMap API** — Live weather widget

### DevOps & Cloud
- **Cloudinary** — Image upload & storage
- **Render.com** — Live deployment & hosting
- **MongoDB Atlas** — Cloud database hosting
- **Git + GitHub** — Version control

---

## 🏗️ Project Architecture

```
WanderLust/
├── controllers/        # Route handler logic (MVC pattern)
│   ├── listings.js
│   ├── reviews.js
│   └── users.js
├── models/             # Mongoose schemas
│   ├── listing.js
│   ├── review.js
│   └── user.js
├── routes/             # Express route definitions
│   ├── listing.js
│   ├── review.js
│   └── user.js
├── views/              # EJS templates
├── public/             # Static assets (CSS, JS, images)
├── utils/              # Helper functions & error handling
├── middleware.js       # Custom middleware (auth, validation)
├── cloudConfig.js      # Cloudinary configuration
├── app.js              # Express app entry point
└── schema.js           # Joi validation schemas
```

---

## 🚀 Getting Started

### Prerequisites
- Node.js v18+
- MongoDB Atlas account
- Cloudinary account
- Groq API key
- OpenWeatherMap API key

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/mohdnazam123/WanderLust-AI-Airbnb-Clone.git
cd WanderLust-AI-Airbnb-Clone

# 2. Install dependencies
npm install

# 3. Set up environment variables
cp .env.example .env
# Fill in your credentials (see below)

# 4. Run the development server
nodemon app.js
```

### Environment Variables

Create a `.env` file in the root directory:

```env
# Database
ATLASDB_URL=your_mongodb_atlas_connection_string

# Session
SECRET=your_session_secret_key

# Cloudinary
CLOUD_NAME=your_cloudinary_cloud_name
CLOUD_API_KEY=your_cloudinary_api_key
CLOUD_API_SECRET=your_cloudinary_api_secret

# AI & Weather
GROQ_API_KEY=your_groq_api_key
OPENWEATHER_API_KEY=your_openweathermap_api_key
```

---

## 🔑 Core Functionality

### Authentication & Authorization
- User registration and login with **Passport.js** local strategy
- **Role-based access control** — only listing owners can edit/delete their properties
- Session-based auth with secure cookie management

### AI Integration
- On listing creation, the app calls **Groq's LLaMA model** via REST API
- Automatically generates a compelling property description based on title and location
- Saves AI-generated content to MongoDB

### Booking System
- Date picker with check-in/check-out validation (prevents double booking)
- **Automatic price calculation** — total = price per night × number of nights
- **My Bookings** page showing all upcoming and past reservations

### Image Management
- Multi-image upload via **Cloudinary** with `multer` middleware
- Automatic image optimization and secure URL storage in MongoDB

---

## 📡 API Routes Overview

| Method | Route | Description | Auth Required |
|--------|-------|-------------|:---:|
| GET | `/listings` | All listings with search filter | ❌ |
| GET | `/listings/new` | New listing form | ✅ |
| POST | `/listings` | Create listing (+ AI description) | ✅ |
| GET | `/listings/:id` | Listing detail + weather + map | ❌ |
| PUT | `/listings/:id` | Update listing | ✅ Owner |
| DELETE | `/listings/:id` | Delete listing | ✅ Owner |
| POST | `/listings/:id/reviews` | Add review | ✅ |
| DELETE | `/listings/:id/reviews/:rid` | Delete review | ✅ Owner |
| POST | `/listings/:id/book` | Create booking | ✅ |
| GET | `/my-bookings` | View all bookings | ✅ |

---

## 🌐 Deployment

The application is deployed on **Render.com** with **MongoDB Atlas** as the cloud database.

- **Platform:** [Render.com](https://render.com) (free tier)
- **Database:** MongoDB Atlas (M0 free cluster)
- **Media Storage:** Cloudinary
- **Live URL:** https://wanderlust-app-cmdu.onrender.com/listings

> ⚠️ Note: The free Render instance may spin down after inactivity — first load can take ~30 seconds.

---

## 🧠 What I Learned

- Designing a **production-grade MVC architecture** in Node.js/Express
- Integrating **third-party APIs** (AI, Maps, Weather, Cloud storage) in a single app
- Implementing **role-based authorization** and secure session management
- Managing **async/await** patterns across multiple API calls
- **Cloud deployment** with environment variable management

---

## 👤 Author

**Mohd Nazam**
- GitHub: [@mohdnazam123](https://github.com/mohdnazam123)
- LinkedIn: [mohd-nazam-4a1365327](https://linkedin.com/in/mohd-nazam-4a1365327)
- Email: monazam78692@gmail.com

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

<p align="center">Built with ❤️ by Mohd Nazam</p>
