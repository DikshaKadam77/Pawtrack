# 🐾 PawTrack – Animal Rescue & Reporting System

PawTrack is a full-stack web application designed to make animal rescue and reporting more organized and accessible. It provides a platform where users can report animals requiring assistance and manage rescue-related information through a centralized system.

## 🚀 Features

* 👤 User registration and authentication
* 🐾 Animal rescue/report submission
* 📋 View and manage reported cases
* 🗂️ Store and manage animal-related information
* 🔄 REST API-based communication between frontend and backend
* 🗄️ Persistent data storage using MySQL
* 💳 Donation/payment functionality *(payment gateway integration currently under development)*

## 🛠️ Tech Stack

### Frontend

* React.js
* JavaScript
* HTML5
* CSS3

### Backend

* Java
* Spring Boot
* REST APIs

### Database

* MySQL

### Development & Deployment

* Git & GitHub
* Docker
* Docker Compose

## 🏗️ Project Architecture

```text
                    ┌─────────────────┐
                    │   React.js UI   │
                    │    Frontend     │
                    └────────┬────────┘
                             │
                          REST API
                             │
                    ┌────────▼────────┐
                    │   Spring Boot   │
                    │     Backend     │
                    └────────┬────────┘
                             │
                          JDBC/JPA
                             │
                    ┌────────▼────────┐
                    │      MySQL      │
                    │     Database    │
                    └─────────────────┘
```

## 📁 Project Structure

```text
PawTrack/
│
├── frontend/              # React.js frontend
│
├── backend/               # Spring Boot backend
│
├── docker-compose.yml     # Docker configuration
│
├── pawtrack_backup.sql    # Database backup
│
└── README.md
```

## ⚙️ Running the Project Locally

### Prerequisites

Make sure you have the following installed:

* Node.js
* npm
* Java JDK
* Maven
* MySQL
* Docker & Docker Compose
* Git

### 1. Clone the repository

```bash
git clone https://github.com/YOUR-USERNAME/PawTrack.git
cd PawTrack
```

### 2. Start the application using Docker

```bash
docker compose up --build
```

This starts the required application services according to the project's Docker configuration.

### 3. Start the frontend

If running the frontend separately:

```bash
cd frontend
npm install
npm run dev
```

The frontend will normally be available at:

```text
http://localhost:5173
```

### 4. Start the backend

If running Spring Boot separately:

```bash
cd backend
./mvnw spring-boot:run
```

On Windows, you can use:

```bash
mvnw.cmd spring-boot:run
```

The backend normally runs on:

```text
http://localhost:8080
```

## 🔐 Environment Variables

Sensitive credentials should not be committed to GitHub.

Create your local environment configuration with the required database and API credentials.

Example:

```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=pawtrack_db
DB_USERNAME=your_username
DB_PASSWORD=your_password
```

Replace the values with your own local configuration.


## 🌐 Live Demo

**Coming soon**

The deployed application link will be added here once deployment is complete.

## 🔮 Future Improvements

* Complete payment gateway integration
* Improve authentication and authorization
* Add email/SMS notifications for rescue cases
* Add image upload for animal reports
* Add location/map-based rescue tracking
* Add an admin dashboard
* Improve reporting and analytics
* Deploy the complete application to the cloud

## 👩‍💻 Contributors

**Diksha Kadam**

Developed as an academic/full-stack project focused on applying frontend, backend, database, and deployment concepts to a real-world animal rescue use case.

## 📄 License

This project is developed for educational and academic purposes.
