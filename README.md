# Scalable Web App - Task Manager

A modern, full-stack task management application with secure authentication, built with **Next.js**, **Node.js/Express**, and **MongoDB**. This project demonstrates production-ready code architecture, security best practices, and scalable design patterns.

## 🐳 Quick Start with Docker (Recommended)

Get the entire application running with **one command**:

```powershell
# Windows
.\docker-start.ps1

# macOS/Linux
./docker-start.sh

# Or manually
docker-compose up --build -d
```

**That's it!** MongoDB, Backend, and Frontend will all be running.

- Frontend: http://localhost:3000
- Backend: http://localhost:5000/api

📖 See **[DOCKER_QUICKSTART.md](./DOCKER_QUICKSTART.md)** for details

## 🚀 Features

### Frontend

- ✅ **Next.js 14** with TypeScript and App Router
- ✅ **Responsive Design** using TailwindCSS (mobile-first approach)
- ✅ **Client-side & Server-side Validation** using React Hook Form
- ✅ **Protected Routes** with authentication guards
- ✅ **State Management** using Zustand with persistence
- ✅ **Modern UI/UX** with Lucide React icons and custom components
- ✅ **Toast Notifications** for user feedback

### Backend

- ✅ **RESTful API** with Node.js and Express
- ✅ **JWT Authentication** with secure token-based sessions
- ✅ **Password Hashing** using bcrypt
- ✅ **MongoDB** with Mongoose ODM
- ✅ **Input Validation** using express-validator
- ✅ **Error Handling** middleware with detailed error responses
- ✅ **CORS** enabled for cross-origin requests
- ✅ **Environment Variables** for configuration

### Dashboard Features

- ✅ User registration and login
- ✅ Profile management with bio and avatar
- ✅ CRUD operations for tasks
- ✅ Search and filter tasks by status, priority, and keywords
- ✅ Sort tasks by date, title, or due date
- ✅ Task priority and status management
- ✅ Due date tracking
- ✅ Secure logout flow

## 📁 Project Structure

```
scalable-webapp/
├── backend/
│   ├── config/
│   │   └── db.js                 # Database connection
│   ├── controllers/
│   │   ├── authController.js     # Authentication logic
│   │   ├── userController.js     # User profile logic
│   │   └── taskController.js     # Task CRUD logic
│   ├── middleware/
│   │   ├── auth.js               # JWT authentication middleware
│   │   └── errorHandler.js       # Global error handler
│   ├── models/
│   │   ├── User.js               # User schema
│   │   └── Task.js               # Task schema
│   ├── routes/
│   │   ├── authRoutes.js         # Auth endpoints
│   │   ├── userRoutes.js         # User endpoints
│   │   └── taskRoutes.js         # Task endpoints
│   ├── utils/
│   │   └── generateToken.js      # JWT token generator
│   ├── .env.example              # Environment variables template
│   ├── .gitignore
│   ├── package.json
│   └── server.js                 # Express app entry point
│
├── frontend/
│   ├── src/
│   │   ├── app/
│   │   │   ├── dashboard/
│   │   │   │   └── page.tsx      # Dashboard page
│   │   │   ├── login/
│   │   │   │   └── page.tsx      # Login page
│   │   │   ├── profile/
│   │   │   │   └── page.tsx      # Profile page
│   │   │   ├── register/
│   │   │   │   └── page.tsx      # Registration page
│   │   │   ├── layout.tsx        # Root layout
│   │   │   ├── page.tsx          # Landing page
│   │   │   └── globals.css       # Global styles
│   │   ├── components/
│   │   │   ├── Navbar.tsx        # Navigation bar
│   │   │   ├── ProtectedRoute.tsx # Route guard
│   │   │   ├── TaskCard.tsx      # Task display card
│   │   │   ├── TaskModal.tsx     # Task create/edit modal
│   │   │   └── TaskFilters.tsx   # Filter component
│   │   ├── lib/
│   │   │   └── axios.ts          # Axios instance with interceptors
│   │   ├── services/
│   │   │   ├── authService.ts    # Auth API calls
│   │   │   └── taskService.ts    # Task API calls
│   │   ├── store/
│   │   │   └── authStore.ts      # Zustand auth store
│   │   ├── styles/
│   │   │   └── globals.css       # Tailwind directives
│   │   └── types/
│   │       └── index.ts          # TypeScript types
│   ├── .env.local.example
│   ├── .gitignore
│   ├── next.config.js
│   ├── package.json
│   ├── postcss.config.js
│   ├── tailwind.config.js
│   └── tsconfig.json
│
├── postman/
│   └── Task-Manager-API.postman_collection.json
│
└── README.md
```

## 🛠️ Tech Stack

### Frontend

- **Framework:** Next.js 14 (React 18)
- **Language:** TypeScript
- **Styling:** TailwindCSS
- **State Management:** Zustand
- **Forms:** React Hook Form
- **HTTP Client:** Axios
- **Icons:** Lucide React
- **Notifications:** React Hot Toast

### Backend

- **Runtime:** Node.js
- **Framework:** Express.js
- **Database:** MongoDB
- **ODM:** Mongoose
- **Authentication:** JWT (jsonwebtoken)
- **Password Hashing:** bcryptjs
- **Validation:** express-validator
- **Environment:** dotenv
- **CORS:** cors

## 📦 Installation & Setup

### Prerequisites

- Node.js (v18 or higher)
- MongoDB (local or cloud instance)
- npm or yarn package manager

### Backend Setup

1. Navigate to the backend directory:

```bash
cd backend
```

2. Install dependencies:

```bash
npm install
```

3. Create `.env` file from example:

```bash
cp .env.example .env
```

4. Configure environment variables in `.env`:

```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/scalable-webapp
JWT_SECRET=your_super_secret_jwt_key_change_this
JWT_EXPIRE=7d
NODE_ENV=development
```

5. Start the backend server:

```bash
# Development mode with nodemon
npm run dev

# Production mode
npm start
```

The backend will run on `http://localhost:5000`

### Frontend Setup

1. Navigate to the frontend directory:

```bash
cd frontend
```

2. Install dependencies:

```bash
npm install
```

3. Create `.env.local` file:

```bash
cp .env.local.example .env.local
```

4. Configure environment variables in `.env.local`:

```env
NEXT_PUBLIC_API_URL=http://localhost:5000/api
```

5. Start the frontend development server:

```bash
npm run dev
```

The frontend will run on `http://localhost:3000`

### MongoDB Setup

#### Option 1: Local MongoDB

```bash
# Install MongoDB locally and start the service
mongod
```

#### Option 2: MongoDB Atlas (Cloud)

1. Create a free account at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a new cluster
3. Get your connection string
4. Update `MONGODB_URI` in backend `.env`

## 🐳 Docker Deployment (Recommended)

The easiest way to run the entire application with MongoDB included!

### Quick Start with Docker

1. **Install Docker Desktop**:

   - Download from https://www.docker.com/products/docker-desktop

2. **Start the application**:

```bash
# Using PowerShell script (Windows)
.\docker-start.ps1

# Or using bash script (macOS/Linux)
./docker-start.sh

# Or manually
docker-compose up --build
```

3. **Access the application**:
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000/api
   - MongoDB: localhost:27017

### Docker Commands

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down

# Stop and remove all data
docker-compose down -v
```

### What's Included in Docker Setup

- ✅ **MongoDB 7.0** - Fully configured with persistent storage
- ✅ **Backend API** - Node.js/Express with automatic restarts
- ✅ **Frontend** - Next.js optimized production build
- ✅ **Health Checks** - Automatic service health monitoring
- ✅ **Networking** - All services connected and configured
- ✅ **Data Persistence** - MongoDB data survives container restarts

**For detailed Docker documentation, see [DOCKER_DEPLOYMENT.md](./DOCKER_DEPLOYMENT.md)**

## 🔐 Security Features

### Password Security

- Passwords are hashed using **bcrypt** with salt rounds
- Passwords are never stored in plain text
- Password field is excluded from query results by default

### JWT Authentication

- Secure token-based authentication
- Tokens expire after configured time (default: 7 days)
- Protected routes require valid JWT token
- Automatic token verification on each request

### Input Validation

- Server-side validation using express-validator
- Client-side validation using React Hook Form
- Data sanitization to prevent injection attacks

### Error Handling

- Centralized error handling middleware
- Detailed error messages in development
- Generic error messages in production
- Proper HTTP status codes

## 📡 API Endpoints

### Authentication

- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (Protected)

### User Profile

- `GET /api/users/profile` - Get user profile (Protected)
- `PUT /api/users/profile` - Update user profile (Protected)

### Tasks

- `GET /api/tasks` - Get all tasks (Protected)
  - Query params: `status`, `priority`, `search`, `sort`
- `GET /api/tasks/:id` - Get single task (Protected)
- `POST /api/tasks` - Create task (Protected)
- `PUT /api/tasks/:id` - Update task (Protected)
- `DELETE /api/tasks/:id` - Delete task (Protected)

### Health Check

- `GET /api/health` - Check API status

## 📮 Postman Collection

A complete Postman collection is included in the `postman/` directory with:

- All API endpoints
- Sample requests and responses
- Environment variables setup
- Automatic token management

**Import Instructions:**

1. Open Postman
2. Click "Import"
3. Select `postman/Task-Manager-API.postman_collection.json`
4. Set environment variable `baseUrl` to your backend URL
5. Login to automatically set the `authToken` variable

## 🚀 Deployment

### Backend Deployment (Recommended: Railway/Render/Heroku)

1. **Railway:**

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login and deploy
railway login
railway init
railway up
```

2. **Render:**

- Connect your GitHub repository
- Select "Web Service"
- Set build command: `npm install`
- Set start command: `npm start`
- Add environment variables from `.env`

3. **Heroku:**

```bash
# Install Heroku CLI and login
heroku login

# Create app
heroku create your-app-name

# Set environment variables
heroku config:set MONGODB_URI=your_mongodb_uri
heroku config:set JWT_SECRET=your_jwt_secret

# Deploy
git push heroku main
```

### Frontend Deployment (Recommended: Vercel/Netlify)

1. **Vercel (Recommended for Next.js):**

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel
```

2. **Netlify:**

- Connect GitHub repository
- Build command: `npm run build`
- Publish directory: `.next`
- Set `NEXT_PUBLIC_API_URL` environment variable

## 📈 Scalability Considerations

### Frontend Scalability

1. **Code Splitting:**

   - Next.js automatically code-splits pages
   - Dynamic imports for large components
   - Lazy loading for improved performance

2. **State Management:**

   - Zustand for lightweight global state
   - React Query can be added for server state caching
   - Easy to migrate to Redux if needed

3. **Performance Optimization:**

   - Image optimization with Next.js Image component
   - Static generation for public pages
   - Incremental Static Regeneration (ISR) for dynamic content
   - API route caching strategies

4. **Deployment:**
   - Vercel Edge Network for global CDN
   - Automatic scaling based on traffic
   - Preview deployments for testing

### Backend Scalability

1. **Database Optimization:**

   - Indexed fields for faster queries (user, status, priority)
   - MongoDB connection pooling
   - Consider sharding for large datasets
   - Implement database read replicas

2. **API Optimization:**

   - Pagination for large result sets
   - Implement rate limiting (e.g., express-rate-limit)
   - Add Redis for caching frequently accessed data
   - Use database query optimization

3. **Horizontal Scaling:**

   - Stateless architecture (JWT tokens)
   - Load balancer ready (PM2, nginx)
   - Containerization with Docker
   - Kubernetes orchestration for microservices

4. **Microservices Architecture:**

   - Separate auth service
   - Separate task service
   - Message queue for async operations (Bull/RabbitMQ)
   - API Gateway for routing (Kong/AWS API Gateway)

5. **Monitoring & Logging:**
   - Implement structured logging (Winston/Pino)
   - Application monitoring (New Relic/Datadog)
   - Error tracking (Sentry)
   - Performance monitoring (PM2)

### Production Recommendations

1. **Security Enhancements:**

   - Implement rate limiting
   - Add helmet.js for HTTP headers
   - Enable HTTPS only
   - Implement refresh tokens
   - Add CSRF protection
   - Regular security audits

2. **Performance:**

   - Enable compression middleware
   - Implement response caching
   - Use CDN for static assets
   - Database connection pooling
   - Query optimization

3. **Reliability:**

   - Implement health checks
   - Add graceful shutdown
   - Database backup strategy
   - Implement circuit breakers
   - Add retry mechanisms

4. **Observability:**
   - Centralized logging
   - Distributed tracing
   - Metrics collection
   - Alerting system
   - Performance dashboards

## 🧪 Testing

### Backend Testing

```bash
cd backend
npm install --save-dev jest supertest
npm test
```

### Frontend Testing

```bash
cd frontend
npm install --save-dev @testing-library/react @testing-library/jest-dom
npm test
```

## 📝 Environment Variables

### Backend (.env)

```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/scalable-webapp
JWT_SECRET=your_jwt_secret_key
JWT_EXPIRE=7d
NODE_ENV=development
CLIENT_URL=http://localhost:3000
```

### Frontend (.env.local)

```env
NEXT_PUBLIC_API_URL=http://localhost:5000/api
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the ISC License.

## 👨‍💻 Developer

Created as a submission for the Frontend Developer Intern position at Bajarangs/PrimeTrade.

## 📧 Contact

For questions or feedback, please contact through the application submission email.

---

**Note:** This is a demonstration project built to showcase full-stack development skills, security practices, and scalable architecture. It's production-ready but should be reviewed and customized for specific use cases before deployment.
