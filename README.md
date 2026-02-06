# Task Management System

A full-stack task management application with a Node.js backend and a premium Flutter mobile app.

## 🚀 Backend Setup
1. **Navigate to backend folder**:
   ```bash
   cd backend
   ```
2. **Install dependencies**:
   ```bash
   npm install
   ```
3. **Create .env file**:
   Create a `.env` file in the `backend` directory with the following:
   ```env
   DATABASE_URL="file:./dev.db"
   JWT_SECRET="your_super_secret_key"
   PORT=3000
   ```
4. **Setup Database**:
   ```bash
   npx prisma migrate dev --name init
   ```
5. **Run Server**:
   ```bash
   npm run dev
   ```
   *(Note: For production/evaluator flow, you can also use `npx ts-node src/server.ts`)*

## 📱 Mobile Setup
1. **Navigate to mobile folder**:
   ```bash
   cd mobile
   ```
2. **Install Flutter packages**:
   ```bash
   flutter pub get
   ```
3. **Run the App**:
   ```bash
   flutter run
   ```

---

## 🛠️ Tech Stack
- **Backend**: Node.js, TypeScript, Express, Prisma ORM, SQLite, JWT, Bcrypt.
- **Mobile**: Flutter, Riverpod (State Management), Dio (Networking), GoRouter (Navigation).

## ✨ Features
- **Premium UI**: Gradient backgrounds, Glassmorphism, Rounded aesthetics.
- **Auth**: User registration and login with secure JWT tokens.
- **Task Management**: CRUD operations, toggle status, swipe-to-delete.
- **Data Persistence**: Local SQLite database.

For a detailed verification guide, see [walkthrough.md](../.gemini/antigravity/brain/316bf6d0-f040-4220-b9f2-a35fc7b7ba5c/walkthrough.md).
