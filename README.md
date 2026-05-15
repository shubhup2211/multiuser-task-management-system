# Multi-User Task Management System

A full-stack task management web application developed using HTML, CSS, JavaScript, Node.js, Express.js, and MySQL. The system allows multiple users to register, log in, and manage their own categorized tasks with filtering and search functionality.

---

# Project Overview

This project is designed to help users organize and manage their daily tasks efficiently. Each user has a separate dashboard where they can create, update, delete, search, and filter tasks.

The project follows a proper full-stack architecture with:

* Frontend for user interaction
* Backend APIs for processing requests
* MySQL relational database for data management

The application also demonstrates database normalization and relationship mapping using foreign keys and JOIN operations.

---

# Features

## Authentication System

* User Registration
* User Login
* Logout Functionality
* User-specific task access

---

## Task Management

* Add New Task
* Edit Existing Task
* Delete Task
* View Tasks
* Search Tasks by Title
* Filter Tasks by Status
* Filter Tasks by Category

---

## Category System

* Category-based task organization
* Separate categories table
* Mapping table implementation
* Dynamic task-category relationships

---

# Technologies Used

## Frontend

* HTML5
* CSS3
* JavaScript

## Backend

* Node.js
* Express.js

## Database

* MySQL

---

# Database Design

## Tables Used

### 1. users

Stores user registration details.

| Column   | Description   |
| -------- | ------------- |
| id       | User ID       |
| name     | User Name     |
| email    | User Email    |
| password | User Password |

---

### 2. tasks

Stores task details.

| Column      | Description        |
| ----------- | ------------------ |
| id          | Task ID            |
| title       | Task Title         |
| description | Task Description   |
| status      | Pending/Completed  |
| created_at  | Task Creation Date |
| user_id     | Owner User ID      |

---

### 3. categories

Stores category names.

| Column | Description   |
| ------ | ------------- |
| id     | Category ID   |
| name   | Category Name |

---

### 4. task_category

Mapping table connecting tasks and categories.

| Column      | Description        |
| ----------- | ------------------ |
| id          | Mapping Record ID  |
| task_id     | Task Reference     |
| category_id | Category Reference |

---

### 5. task_assignments (Future Scope)

Used for assigning tasks between users.

| Column      | Description   |
| ----------- | ------------- |
| id          | Assignment ID |
| task_id     | Assigned Task |
| assigned_to | Assigned User |

---

# Database Concepts Used

* Primary Keys
* Foreign Keys
* JOIN Queries
* CRUD Operations
* Database Normalization
* Many-to-Many Relationship
* Relational Database Design

---

# Relationship Structure

## One-to-Many Relationship

* One User → Many Tasks

Implemented using:

```text
user_id in tasks table
```

---

## Many-to-Many Relationship

* One Task → One Category
* One Category → Many Tasks

Implemented using:

```text
task_category mapping table
```

---

# API Routes

## Authentication Routes

| Method | Route     | Purpose       |
| ------ | --------- | ------------- |
| POST   | /register | Register User |
| POST   | /login    | Login User    |

---

## Task Routes

| Method | Route               | Purpose         |
| ------ | ------------------- | --------------- |
| GET    | /tasks/user/:userId | Get User Tasks  |
| GET    | /tasks/:id          | Get Single Task |
| POST   | /tasks              | Add Task        |
| PUT    | /tasks/:id          | Update Task     |
| DELETE | /tasks/:id          | Delete Task     |

---

# Project Structure

```text
multiuser-task-management-system/
│
├── backend/
│   ├── db.js
│   ├── routes.js
│   ├── server.js
│   ├── package.json
│   └── node_modules/
│
├── frontend/
│   ├── index.html
│   ├── login.html
│   ├── register.html
│   ├── script.js
│   ├── style.css
│   └── style_index.css
│
├── database/
│   └── multiuser_taskflow.sql
│
├── screenshots/
│
├── .gitignore
│
└── README.md
```

---

# How to Run the Project

## Step 1: Clone Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_LINK
```

---

## Step 2: Open Project Folder

```bash
cd multiuser-task-management-system
```

---

# Backend Setup

## Step 3: Open Backend Folder

```bash
cd backend
```

---

## Step 4: Install Dependencies

```bash
npm install
```

---

## Step 5: Configure Database

Open:

```text
backend/db.js
```

Update database credentials:

```js
host: "localhost",
user: "root",
password: "YOUR_PASSWORD",
database: "multiuser_taskflow"
```

---

## Step 6: Import Database

Import:

```text
database/multiuser_taskflow.sql
```

into MySQL.

---

## Step 7: Start Backend Server

```bash
node server.js
```

Server runs on:

```text
http://localhost:3000
```

---

# Frontend Setup

## Step 8: Open Frontend

Open frontend folder using:

* VS Code Live Server

OR

* Open login.html directly in browser

---

# Default Categories

| ID | Category    |
| -- | ----------- |
| 1  | Others      |
| 2  | Development |
| 3  | Design      |
| 4  | Testing     |

---

# Future Scope

* Admin Panel
* Task Assignment System
* Notifications
* Team Collaboration
* Dynamic Categories
* Due Dates
* Priority Levels
* JWT Authentication

---

# Challenges Faced

* Managing multi-user task separation
* Handling category relationships
* Updating category mapping during task edit
* Maintaining database normalization
* Synchronizing frontend and backend category mapping

---

# Learning Outcomes

Through this project, the following concepts were learned and implemented:

* Full-stack development workflow
* REST API development
* CRUD operations
* Database relationship handling
* User authentication
* Frontend-backend communication
* SQL JOIN queries
* Project structuring

---

# Author

Shubham Phadtare

MCA Student
