# API Documentation

This document describes the backend API endpoints required for the Graduation Project Platform.

## Base URL
```
https://api.graduation-projects.com
```

## Authentication

All authenticated endpoints require a Bearer token in the Authorization header:
```
Authorization: Bearer <token>
```

## Response Format

### Success Response
```json
{
  "success": true,
  "data": {...},
  "message": "Success message"
}
```

### Error Response
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Error description"
  }
}
```

## Endpoints

### Authentication

#### POST /api/auth/login
Login a user with email and password.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "token": "jwt_token_here",
    "user": {
      "id": "user123",
      "name": "John Doe",
      "email": "user@example.com",
      "type": "student",
      "college": "Computer Science College",
      "department": "Software Engineering",
      "skills": ["Flutter", "Python"],
      "profile_image": "https://...",
      "bio": "Student bio",
      "phone_number": "+1234567890",
      "project_ids": ["proj1", "proj2"],
      "rating": 4.5,
      "graduation_year": 2024,
      "is_verified": true,
      "created_at": "2024-01-01T00:00:00Z",
      "updated_at": "2024-01-01T00:00:00Z"
    }
  }
}
```

#### POST /api/auth/register
Register a new user.

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "user@example.com",
  "password": "password123",
  "type": "student",
  "college": "Computer Science College",
  "department": "Software Engineering"
}
```

**Response:** Same as login

#### POST /api/auth/logout
Logout the current user.

**Headers:** Requires authentication

**Response:**
```json
{
  "success": true,
  "message": "Logged out successfully"
}
```

#### POST /api/auth/forgot-password
Request a password reset email.

**Request Body:**
```json
{
  "email": "user@example.com"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Password reset email sent"
}
```

#### POST /api/auth/reset-password
Reset password with token.

**Request Body:**
```json
{
  "token": "reset_token",
  "password": "new_password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Password reset successfully"
}
```

#### POST /api/auth/verify-email
Verify email address.

**Request Body:**
```json
{
  "token": "verification_token"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Email verified successfully"
}
```

#### POST /api/auth/refresh
Refresh authentication token.

**Headers:** Requires authentication

**Response:**
```json
{
  "success": true,
  "data": {
    "token": "new_jwt_token"
  }
}
```

---

### Users

#### GET /api/users/:id
Get user profile by ID.

**Headers:** Requires authentication

**Response:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "user123",
      "name": "John Doe",
      ...
    }
  }
}
```

#### PUT /api/users/:id
Update user profile.

**Headers:** Requires authentication

**Request Body:**
```json
{
  "name": "John Doe",
  "bio": "Updated bio",
  "skills": ["Flutter", "Python", "Firebase"],
  "phone_number": "+1234567890"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "user": {...}
  }
}
```

#### GET /api/users/:id/projects
Get all projects for a user.

**Headers:** Requires authentication

**Query Parameters:**
- `page` (optional): Page number (default: 1)
- `limit` (optional): Items per page (default: 20)

**Response:**
```json
{
  "success": true,
  "data": {
    "projects": [...],
    "pagination": {
      "current_page": 1,
      "total_pages": 5,
      "total_items": 100,
      "items_per_page": 20
    }
  }
}
```

---

### Projects

#### GET /api/projects
Get list of projects with filters.

**Query Parameters:**
- `page` (optional): Page number
- `limit` (optional): Items per page
- `category` (optional): Filter by category
- `tech` (optional): Filter by technology
- `year` (optional): Filter by academic year
- `search` (optional): Search query
- `sort` (optional): Sort field (rating, views, created_at)
- `order` (optional): Sort order (asc, desc)
- `featured` (optional): Show only featured projects

**Response:**
```json
{
  "success": true,
  "data": {
    "projects": [
      {
        "id": "proj123",
        "title": "Smart Project Management System",
        "description": "AI-powered project management...",
        "category": "artificialIntelligence",
        "tech_stack": ["Flutter", "Python", "TensorFlow"],
        "team_members": [
          {
            "user_id": "user123",
            "name": "John Doe",
            "role": "Team Leader",
            "profile_image": "https://..."
          }
        ],
        "images": [
          {
            "id": "img1",
            "url": "https://...",
            "type": "image",
            "thumbnail_url": "https://..."
          }
        ],
        "videos": [],
        "documents": [],
        "rating": 4.8,
        "ratings_count": 45,
        "comments_count": 23,
        "views_count": 1250,
        "github_url": "https://github.com/...",
        "live_url": "https://example.com",
        "supervisor_id": "sup123",
        "supervisor_name": "Dr. Ahmed",
        "academic_year": 2024,
        "college": "Computer Science College",
        "department": "Software Engineering",
        "privacy": "public",
        "is_featured": true,
        "is_published": true,
        "tags": ["AI", "Project Management"],
        "created_at": "2024-01-01T00:00:00Z",
        "updated_at": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {...}
  }
}
```

#### GET /api/projects/:id
Get project details by ID.

**Response:**
```json
{
  "success": true,
  "data": {
    "project": {...}
  }
}
```

#### POST /api/projects
Create a new project.

**Headers:** Requires authentication

**Request Body:**
```json
{
  "title": "Project Title",
  "description": "Detailed description...",
  "category": "webDevelopment",
  "tech_stack": ["Flutter", "Node.js"],
  "team_members": [
    {
      "user_id": "user123",
      "name": "John Doe",
      "role": "Team Leader"
    }
  ],
  "images": ["image_id_1", "image_id_2"],
  "videos": ["video_id_1"],
  "documents": ["doc_id_1"],
  "github_url": "https://github.com/...",
  "live_url": "https://example.com",
  "supervisor_id": "sup123",
  "academic_year": 2024,
  "privacy": "public",
  "tags": ["web", "mobile"]
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "project": {...}
  },
  "message": "Project created successfully"
}
```

#### PUT /api/projects/:id
Update a project.

**Headers:** Requires authentication

**Request Body:** Same as create (partial updates allowed)

**Response:**
```json
{
  "success": true,
  "data": {
    "project": {...}
  },
  "message": "Project updated successfully"
}
```

#### DELETE /api/projects/:id
Delete a project.

**Headers:** Requires authentication

**Response:**
```json
{
  "success": true,
  "message": "Project deleted successfully"
}
```

#### POST /api/projects/:id/rate
Rate a project.

**Headers:** Requires authentication

**Request Body:**
```json
{
  "rating": 4.5,
  "comment": "Great project!"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "rating": {
      "id": "rating123",
      "user_id": "user123",
      "project_id": "proj123",
      "rating": 4.5,
      "comment": "Great project!",
      "created_at": "2024-01-01T00:00:00Z"
    }
  },
  "message": "Rating added successfully"
}
```

#### GET /api/projects/:id/comments
Get comments for a project.

**Query Parameters:**
- `page` (optional): Page number
- `limit` (optional): Items per page

**Response:**
```json
{
  "success": true,
  "data": {
    "comments": [
      {
        "id": "comment123",
        "user_id": "user123",
        "user_name": "John Doe",
        "user_image": "https://...",
        "rating": 4.5,
        "comment": "Great project!",
        "created_at": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {...}
  }
}
```

#### POST /api/projects/:id/view
Increment project view count.

**Response:**
```json
{
  "success": true,
  "data": {
    "views_count": 1251
  }
}
```

---

### Media Upload

#### POST /api/upload/image
Upload an image file.

**Headers:**
- Requires authentication
- Content-Type: multipart/form-data

**Request Body:**
```
file: (binary image file)
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "img123",
    "url": "https://cdn.example.com/images/img123.jpg",
    "thumbnail_url": "https://cdn.example.com/thumbnails/img123.jpg",
    "type": "image",
    "file_size": 102400
  }
}
```

#### POST /api/upload/video
Upload a video file.

**Headers:**
- Requires authentication
- Content-Type: multipart/form-data

**Request Body:**
```
file: (binary video file)
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "vid123",
    "url": "https://cdn.example.com/videos/vid123.mp4",
    "thumbnail_url": "https://cdn.example.com/thumbnails/vid123.jpg",
    "type": "video",
    "file_size": 5242880
  }
}
```

#### POST /api/upload/document
Upload a document file.

**Headers:**
- Requires authentication
- Content-Type: multipart/form-data

**Request Body:**
```
file: (binary document file)
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": "doc123",
    "url": "https://cdn.example.com/documents/doc123.pdf",
    "type": "document",
    "file_name": "project_report.pdf",
    "file_size": 1048576
  }
}
```

---

### Competitions

#### GET /api/competitions
Get list of competitions.

**Query Parameters:**
- `status` (optional): active, upcoming, ended
- `page` (optional): Page number
- `limit` (optional): Items per page

**Response:**
```json
{
  "success": true,
  "data": {
    "competitions": [
      {
        "id": "comp123",
        "title": "Best AI Project 2024",
        "description": "Competition description...",
        "start_date": "2024-01-01T00:00:00Z",
        "end_date": "2024-12-31T23:59:59Z",
        "prize": "10000 USD",
        "status": "active",
        "participants_count": 50,
        "image": "https://...",
        "created_at": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {...}
  }
}
```

#### POST /api/competitions/:id/join
Join a competition.

**Headers:** Requires authentication

**Request Body:**
```json
{
  "project_id": "proj123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Successfully joined competition"
}
```

---

### Chat

#### GET /api/chat/projects/:projectId/messages
Get chat messages for a project.

**Headers:** Requires authentication

**Query Parameters:**
- `page` (optional): Page number
- `limit` (optional): Items per page

**Response:**
```json
{
  "success": true,
  "data": {
    "messages": [
      {
        "id": "msg123",
        "user_id": "user123",
        "user_name": "John Doe",
        "user_image": "https://...",
        "message": "Hello team!",
        "created_at": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {...}
  }
}
```

#### POST /api/chat/projects/:projectId/messages
Send a message to project chat.

**Headers:** Requires authentication

**Request Body:**
```json
{
  "message": "Hello team!"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "message": {
      "id": "msg124",
      "user_id": "user123",
      "user_name": "John Doe",
      "message": "Hello team!",
      "created_at": "2024-01-01T00:00:00Z"
    }
  }
}
```

---

### Collaboration

#### POST /api/projects/:id/collaborate
Request to collaborate on a project.

**Headers:** Requires authentication

**Request Body:**
```json
{
  "message": "I would like to collaborate on this project"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Collaboration request sent"
}
```

#### GET /api/collaborations
Get collaboration requests.

**Headers:** Requires authentication

**Query Parameters:**
- `status` (optional): pending, accepted, rejected
- `type` (optional): sent, received

**Response:**
```json
{
  "success": true,
  "data": {
    "collaborations": [
      {
        "id": "collab123",
        "project_id": "proj123",
        "project_title": "Project Title",
        "from_user_id": "user123",
        "from_user_name": "John Doe",
        "to_user_id": "user456",
        "status": "pending",
        "message": "I would like to collaborate...",
        "created_at": "2024-01-01T00:00:00Z"
      }
    ]
  }
}
```

---

## Error Codes

| Code | Description |
|------|-------------|
| `UNAUTHORIZED` | Authentication required |
| `FORBIDDEN` | Access denied |
| `NOT_FOUND` | Resource not found |
| `VALIDATION_ERROR` | Invalid input data |
| `DUPLICATE_ENTRY` | Resource already exists |
| `SERVER_ERROR` | Internal server error |

## Rate Limiting

- **Authentication endpoints**: 5 requests per minute
- **Upload endpoints**: 10 requests per minute
- **Other endpoints**: 100 requests per minute

Rate limit headers:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 99
X-RateLimit-Reset: 1640995200
```

## WebSocket (Optional for Real-time Features)

Connect to: `wss://api.graduation-projects.com/ws`

### Events

#### Join Project Chat
```json
{
  "type": "join",
  "project_id": "proj123"
}
```

#### Send Message
```json
{
  "type": "message",
  "project_id": "proj123",
  "message": "Hello!"
}
```

#### Receive Message
```json
{
  "type": "message",
  "project_id": "proj123",
  "user_id": "user123",
  "user_name": "John Doe",
  "message": "Hello!",
  "timestamp": "2024-01-01T00:00:00Z"
}
```

---

**Note:** All timestamps are in ISO 8601 format (UTC).
