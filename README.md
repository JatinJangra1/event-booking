Event Booking Application
This is a full-stack mobile application designed to simplify the process of booking venues and services for various events. The project features a Flutter-based mobile frontend and a robust Node.js backend, built to match a modern, professional UI design.

🌟 Features
User Authentication: Secure user registration and login system using JWT (JSON Web Tokens).

Dynamic Home Screen: A modern, category-based home screen allows users to browse different event services like "Banquets & Venues."

Detailed Booking Form: An intuitive and comprehensive form for users to submit their event requirements, including dates, number of guests, catering preferences, and budget, with a UI that matches the provided design.

User-Specific Data: Users can view a list of all their past and current bookings.

Notifications: A dedicated screen to view updates and notifications related to bookings.

Scalable Architecture: The frontend is built using a clean architecture with Provider for state management, and the backend uses a modular route-controller-model structure.

🛠️ Tech Stack
Frontend (Mobile App):

Framework: Flutter

Language: Dart

State Management: Provider

HTTP Client: http package

Secure Storage: flutter_secure_storage

Backend (Server):

Framework: Node.js with Express.js

Database: MongoDB with Mongoose ODM

Authentication: JSON Web Tokens (jsonwebtoken)

Environment Variables: dotenv

📂 Project Structure
The project is organized into two main directories in a single repository:

frontend/: Contains the complete Flutter mobile application source code.

backend/: Contains the Node.js and Express.js REST API server source code.

🚀 Getting Started
Follow these instructions to get a copy of the project up and running on your local machine for development and testing.

Prerequisites
Node.js (v16 or later)

Flutter SDK

MongoDB installed and running locally, or a MongoDB Atlas cluster.

A code editor like VS Code.

An account on Cloudinary for image hosting (optional, for avatar uploads).

⚙️ Backend Setup
Navigate to the backend directory:

cd backend

Install dependencies:

npm install

Create an environment file:
Create a file named .env in the backend root directory and add the following variables. Replace the placeholder values with your actual data.

# Your MongoDB connection string (local or cloud)
MONGODB_URI=mongodb://127.0.0.1:27017/event-booking-app

# A strong, random string for signing JWTs
JWT_SECRET=your_super_secret_jwt_key_here

# Port for the server to run on
PORT=3000

Start the server:

npm run dev

The server should now be running on http://localhost:3000.

📱 Frontend Setup
Navigate to the frontend directory:

cd frontend

Install dependencies:

flutter pub get

Configure the Backend URL:
Open the file lib/services/api_service.dart and update the _baseUrl constant to point to your backend server.

If using an Android Emulator, the URL is typically http://10.0.2.2:3000/api.

If using a physical device, use your computer's local IP address (e.g., http://192.168.1.10:3000/api).

Run the app:

flutter run

Select your desired device (e.g., Chrome, an emulator, or a physical device), and the app will build and run.