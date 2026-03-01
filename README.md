# Gulftecs - Industrial Hardware Company Website

A full-stack professional company website for Gulftecs, a hardware company. The project includes a React frontend with Node.js/Express backend and PostgreSQL database.

## 📁 Project Structure

```
Gulftecs/
├── backend/                    # Node.js + Express Backend
│   ├── src/
│   │   ├── app.js             # Express app configuration
│   │   ├── config/
│   │   │   └── database.js    # PostgreSQL connection
│   │   ├── controllers/
│   │   │   └── productsController.js
│   │   ├── middleware/
│   │   │   └── errorHandler.js
│   │   └── routes/
│   │       └── products.js
│   ├── .env                   # Environment variables
│   ├── .env.example          # Environment template
│   ├── database.sql           # SQL setup & sample data
│   ├── package.json
│   └── server.js             # Entry point
│
├── frontend/                   # React Frontend (Vite-like structure)
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.js & .css
│   │   │   ├── Footer.js & .css
│   │   │   └── ProductCard.js & .css
│   │   ├── pages/
│   │   │   ├── Home.js & .css
│   │   │   ├── About.js & .css
│   │   │   ├── Products.js & .css
│   │   │   └── Contact.js & .css
│   │   ├── services/
│   │   │   └── api.js         # Axios API service
│   │   ├── App.js
│   │   ├── App.css
│   │   ├── index.js
│   │   └── index.css
│   ├── package.json
│   └── README.md
│
└── README.md                   # This file
```

## 🚀 Prerequisites

Before running the project, ensure you have the following installed:

- **Node.js** (v14 or higher)
- **npm** (v6 or higher)
- **PostgreSQL** (v12 or higher)

## 🛠️ Database Setup

### Step 1: Install PostgreSQL
If you don't have PostgreSQL installed, download and install it from:
- Windows: https://www.postgresql.org/download/windows/
- Mac: https://www.postgresql.org/download/macos/
- Linux: Use your package manager (e.g., `sudo apt install postgresql`)

### Step 2: Create Database
Open pgAdmin or psql and create a new database:

```
sql
CREATE DATABASE gulftecs;
```

### Step 3: Run SQL Setup
Execute the SQL commands from `backend/database.sql`:

1. Create the products table
2. Insert sample data (20 products)

You can run this using psql:
```
bash
psql -U postgres -d gulftecs -f backend/database.sql
```

Or copy and paste the contents of `backend/database.sql` into pgAdmin query tool.

### Step 4: Configure Environment Variables
Edit `backend/.env` with your PostgreSQL credentials:

```
env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database Configuration
DB_HOST=localhost
DB_PORT=5432
DB_NAME=gulftecs
DB_USER=postgres
DB_PASSWORD=your_password
```

## 💻 Running the Backend

### Step 1: Navigate to Backend Directory
```
bash
cd backend
```

### Step 2: Install Dependencies
```
bash
npm install
```

### Step 3: Start the Server
```
bash
npm start
# or for development with auto-reload
npm run dev
```

The backend will run on http://localhost:5000

### API Endpoints
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /api/products | Get all products |
| GET | /api/products/:id | Get single product |
| POST | /api/products | Create new product |

## 🖥️ Running the Frontend

### Step 1: Navigate to Frontend Directory
```
bash
cd frontend
```

### Step 2: Install Dependencies
```
bash
npm install
```

### Step 3: Start the Development Server
```
bash
npm start
```

The frontend will run on http://localhost:3000

## 🔧 Tech Stack

### Frontend
- React 19
- React Router DOM 6
- Axios
- CSS3 (Custom corporate design)

### Backend
- Node.js
- Express.js
- PostgreSQL (pg driver)
- CORS
- Dotenv

### Database
- PostgreSQL

## 🎨 Design Features

- **Corporate Blue/Gray Theme**: Professional industrial look
- **Fully Responsive**: Works on all screen sizes
- **Modern UI**: Clean, professional layout
- **Pages Included**:
  - Home: Hero section, features, about preview, CTA
  - About: Company info, mission/vision, timeline, team
  - Products: Grid layout with search, fetched from API
  - Contact: Form with validation, contact info, map

## 📝 Environment Variables

### Backend (.env)
```
env
PORT=5000
NODE_ENV=development
DB_HOST=localhost
DB_PORT=5432
DB_NAME=gulftecs
DB_USER=postgres
DB_PASSWORD=your_password
```

### Frontend
The frontend uses a proxy to the backend in package.json, so API calls to `/api/*` will be forwarded to `http://localhost:5000`.

## 🔨 Building for Production

### Frontend
```
bash
cd frontend
npm run build
```

This creates an optimized production build in the `build` folder.

### Backend
The backend can be deployed to any Node.js hosting service like:
- Render
- Railway
- Heroku
- DigitalOcean App Platform
- AWS Elastic Beanstalk

## 📄 License

This project is for demonstration purposes.

## 👏 Acknowledgments

- Sample product images from Unsplash
- Design inspired by industrial company websites
