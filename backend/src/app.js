const express = require('express')
const cors = require('cors')
const errorHandler = require('./middleware/errorHandler')

const app = express()   // ✅ FIRST create app

// Middlewares
app.use(cors())
app.use(express.json())

// Routes
const productRoutes = require('./routes/products')
app.use('/api/products', productRoutes)

// Test route
app.get('/', (req, res) => {
  res.send('API Running')
})

// Error handling middleware (must be last)
app.use(errorHandler)

module.exports = app
