# Teacher Attendance Management System

A full-stack, mobile-first web application for teacher attendance management. Built with **Next.js**, **Node.js/Express**, **PostgreSQL**, and **Prisma ORM**.

---

## 📁 Project Structure

```
Attendancesystem/
├── backend/                   # Node.js + Express + Prisma API
│   ├── prisma/
│   │   ├── schema.prisma      # Database schema (5 models)
│   │   └── seed.js            # Sample data seeder
│   ├── src/
│   │   ├── middleware/auth.js  # JWT verification middleware
│   │   ├── routes/
│   │   │   ├── auth.js        # POST /api/auth/login
│   │   │   ├── teachers.js    # GET  /api/teachers/me
│   │   │   ├── students.js    # GET  /api/students?classId=
│   │   │   └── attendance.js  # GET/POST/PUT /api/attendance
│   │   └── index.js           # Express server entry
│   ├── .env.example
│   └── package.json
└── frontend/                  # Next.js 14 + Tailwind CSS
    ├── app/
    │   ├── layout.js           # Root layout (metadata + toasts)
    │   ├── page.js             # Redirects → /login or /dashboard
    │   ├── login/page.js       # Login form
    │   ├── dashboard/page.js   # Classes overview
    │   ├── attendance/[classId]/page.js  # Mark/edit attendance
    │   └── profile/page.js     # Teacher profile
    ├── components/
    │   └── BottomNav.js        # Fixed bottom navigation
    ├── lib/
    │   ├── api.js              # Fetch wrapper + API calls
    │   └── auth.js             # JWT localStorage helpers
    ├── .env.example
    └── package.json
```

---

## 🚀 Local Development Setup

### Prerequisites
- **Node.js** v18+ ([download](https://nodejs.org))
- **PostgreSQL** (No longer needed, using SQLite for instant dev setup)
- **npm** v9+

---

### Step 1 — Clone & Navigate

```bash
cd Attendancesystem
```

---

### Step 2 — Setup Backend

```bash
cd backend

# 1. Install dependencies
npm install

# 2. Push schema to DB & generate Prisma client
#    (this creates the SQLite `dev.db` file automatically)
npm run db:push

# 3. Seed sample data
npm run db:seed

# 4. Start backend server (dev mode with auto-reload)
npm run dev
```

Backend runs at **http://localhost:4000**

---

### Step 3 — Setup Frontend

Open a **new terminal**:

```bash
cd frontend

# 1. Install dependencies
npm install

# 2. Copy and fill environment variables
copy .env.example .env.local
```

Edit `frontend/.env.local`:
```env
NEXT_PUBLIC_API_URL=http://localhost:4000
```

```bash
# 3. Start frontend dev server
npm run dev
```

Frontend runs at **http://localhost:3000**

---

### 🎉 Test the App

Open **http://localhost:3000** in your browser.

| Account | Employee ID | Password |
|---------|-------------|----------|
| Rajesh Kumar (Math) | `EMP001` | `password123` |
| Priya Sharma (CS)   | `EMP002` | `password456` |

---

## 🏗️ Build for Production

```bash
# Backend — no build step needed (Node.js)
cd backend && npm start

# Frontend — build optimized bundle
cd frontend && npm run build && npm start
```

---

## ☁️ Deployment Guide

### Backend → Railway

1. Create account at [railway.app](https://railway.app)
2. Click **New Project** → **Deploy from GitHub repo** → select `Attendancesystem/backend`
3. Add a **PostgreSQL** service in the same project
4. Set environment variables in Railway (Settings → Variables):
   ```
   DATABASE_URL   → (auto-set by Railway PostgreSQL plugin)
   JWT_SECRET     → your_production_secret
   FRONTEND_URL   → https://your-frontend.vercel.app
   PORT           → 4000
   ```
5. Add build command: `npm run db:push && npm run db:seed`
6. Add start command: `npm start`
7. Deploy! Railway gives you a URL like `https://backend-xxx.railway.app`

### Backend → Render (Alternative)

1. Create account at [render.com](https://render.com)
2. New → **Web Service** → connect GitHub repo → root directory: `backend`
3. Runtime: **Node**, Build command: `npm install && npx prisma generate && npm run db:push`
4. Start command: `npm start`
5. Add a **PostgreSQL** database service
6. Set environment variables (same as Railway)
7. On first deploy, seed manually: run `npm run db:seed` in Render shell

### Frontend → Vercel

1. Create account at [vercel.com](https://vercel.com)
2. Import GitHub repo → select root directory: `frontend`
3. Framework: **Next.js** (auto-detected)
4. Set environment variable:
   ```
   NEXT_PUBLIC_API_URL → https://your-backend.railway.app
   ```
5. Click **Deploy**!

---

## 🔌 API Reference

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/auth/login` | ❌ | Login → returns JWT |
| GET | `/api/teachers/me` | ✅ | Teacher profile + classes |
| GET | `/api/students?classId=` | ✅ | Students with attendance % |
| GET | `/api/attendance?classId=&date=` | ✅ | Records for a date |
| POST | `/api/attendance` | ✅ | Bulk mark/upsert attendance |
| PUT | `/api/attendance/:id` | ✅ | Update single record |

---

## 🗄️ Database Schema

```
Teacher ──< TeacherClass >── Class
                                │
                            Student
                                │
                        AttendanceRecord
```

- `TeacherClass` — many-to-many join between teachers and classes
- `AttendanceRecord` — unique per (student, class, date)
- `AttendanceStatus` enum: `PRESENT | ABSENT | LATE`
- `ClassType` enum: `CLASS | DIVISION | LAB`

---

## 📱 Features

- ✅ JWT authentication with 7-day token expiry
- ✅ Mobile-first responsive design (works as PWA on phones)
- ✅ Dashboard with class cards and attendance % badges
- ✅ Mark attendance: Present / Absent / Late per student
- ✅ Edit existing attendance records (inline auto-save)
- ✅ Filter attendance by date with date picker
- ✅ Student overview with attendance % progress bars
- ✅ Profile page with assigned classes
- ✅ Bottom navigation bar (Dashboard | Profile | Logout)
- ✅ Toast notifications for all actions
- ✅ Skeleton loading states
