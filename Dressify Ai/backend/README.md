# Dressify AI Backend

Express.js backend server for the Dressify AI fashion recommendation platform.

## Setup Instructions

### Prerequisites
- Node.js (v14 or higher)
- npm or yarn

### Installation

1. Navigate to the backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

### Running the Server

**Development mode (with auto-reload):**
```bash
npm run dev
```

**Production mode:**
```bash
npm start
```

The server will start on `http://127.0.0.1:8000`

## API Endpoints

### Authentication Routes (`/api/auth`)

- **POST /api/auth/signup** - Register a new user
  ```json
  {
    "fullname": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }
  ```

- **POST /api/auth/login** - Login user
  ```json
  {
    "email": "john@example.com",
    "password": "password123"
  }
  ```

- **GET /api/auth/users** - Get all users (testing only)

### Fashion Routes (`/api/fashion`)

- **GET /api/fashion/items** - Get all fashion items

- **GET /api/fashion/items/:category** - Get items by category

- **POST /api/fashion/recommendations** - Get AI recommendations
  ```json
  {
    "userId": "user123",
    "preferences": ["casual", "blue"]
  }
  ```

## Environment Variables

Create a `.env` file in the backend directory:

```
PORT=8000
MONGODB_URI=mongodb://localhost:27017/dressify
JWT_SECRET=your_jwt_secret_key_here
NODE_ENV=development
```

## Features

- User authentication (signup/login)
- JWT token generation
- Password hashing with bcryptjs
- CORS enabled for frontend communication
- Fashion recommendation endpoints
- Error handling middleware

## Development Notes

- Currently uses in-memory storage for users
- Replace with MongoDB for production
- Add JWT verification middleware for protected routes
- Implement actual AI recommendations with Python backend integration

## Dependencies

- **express** - Web framework
- **cors** - Cross-origin resource sharing
- **dotenv** - Environment variable management
- **body-parser** - Request body parsing
- **bcryptjs** - Password hashing
- **jsonwebtoken** - JWT creation and verification
- **mongoose** - MongoDB ODM (for future database integration)
- **nodemon** - Auto-restart during development
