# Construction Site Management System

A comprehensive multi-tenant construction site management platform with role-based dashboards.

## 🏗️ Overview

This system provides construction site management with 4 distinct user roles:
- **Super Admin**: Platform owner with global control
- **Admin**: Organization-level management
- **Site Supervisor**: On-site daily operations
- **Client**: Project monitoring and oversight

## 🚀 Tech Stack

### Backend
- Node.js + Express + TypeScript
- PostgreSQL + Prisma ORM
- JWT Authentication
- File Upload & Encryption
- Rate Limiting & Security

### Frontend
- React 18 + TypeScript
- Vite
- Tailwind CSS
- React Router v6
- Axios
- PWA Support (Offline Mode)

## 📦 Installation

### Prerequisites
- Node.js 18+ 
- PostgreSQL 14+
- npm or yarn

### Backend Setup

```bash
cd backend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Edit .env and configure your database and other settings

# Generate Prisma client
npm run prisma:generate

# Run migrations
npm run prisma:migrate

# Start development server
npm run dev
```

The backend will run on `http://localhost:5000`

### Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env

# Edit .env if needed (API URL already configured for development)

# Start development server
npm run dev
```

The frontend will run on `http://localhost:3000`

## 🗄️ Database Setup

1. Create a PostgreSQL database:
```sql
CREATE DATABASE construction_db;
```

2. Update `.env` in backend folder with your database credentials:
```
DATABASE_URL="postgresql://username:password@localhost:5432/construction_db"
```

3. Run Prisma migrations:
```bash
cd backend
npm run prisma:migrate
```

## 🔑 Default Accounts

After running migrations, you can create test accounts:

**Super Admin**
- Email: superadmin@test.com
- Password: password

**Admin**
- Email: admin@test.com
- Password: password

**Supervisor**
- Email: supervisor@test.com
- Password: password

**Client**
- Email: client@test.com
- Password: password

## 📱 Features

### Smart Features
- ✅ GPS verification for clock-in/out
- ✅ Face recognition/selfie verification
- ✅ Auto alerts for low resources
- ✅ Offline mode (PWA)
- ✅ Document encryption

### Analytics
- 📊 Attendance charts
- 📈 Resource usage trends
- ⏰ Supervisor punctuality reports
- 📅 Visual project timeline
- 📄 Export to PDF/CSV

### Security
- 🔐 JWT authentication
- 🔒 Role-based access control (RBAC)
- 📝 Audit logs
- 🔐 Encrypted file storage
- 🏢 Multi-tenant isolation
- 🚫 Rate limiting

## 🎯 Project Structure

```
construction-site-management/
├── backend/
│   ├── prisma/
│   │   └── schema.prisma
│   ├── src/
│   │   ├── config/
│   │   ├── controllers/
│   │   ├── middleware/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── types/
│   │   ├── utils/
│   │   └── server.ts
│   ├── package.json
│   └── tsconfig.json
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── contexts/
│   │   ├── pages/
│   │   ├── services/
│   │   ├── types/
│   │   ├── App.tsx
│   │   └── main.tsx
│   ├── package.json
│   └── vite.config.ts
│
└── README.md
```

## 🔧 Development

### Backend
```bash
cd backend
npm run dev      # Start dev server with hot reload
npm run build    # Build for production
npm start        # Run production build
```

### Frontend
```bash
cd frontend
npm run dev      # Start dev server
npm run build    # Build for production
npm run preview  # Preview production build
```

## 📚 API Documentation

API runs on `http://localhost:5000/api`

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login
- `GET /api/auth/profile` - Get user profile
- `PUT /api/auth/change-password` - Change password

*More endpoints will be documented as features are implemented.*

## 🚀 Deployment

Coming soon: Docker configuration and deployment guide.

## 📝 License

Private - All rights reserved

## 👨‍💻 Developer

Built with ❤️ for construction site management
