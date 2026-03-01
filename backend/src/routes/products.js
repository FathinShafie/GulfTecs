const express = require('express')
const router = express.Router()
const productsController = require('../controllers/productsController')

// Routes
// GET /api/products - Get all products
router.get('/', productsController.getAllProducts)

// GET /api/products/:id - Get single product by ID
router.get('/:id', productsController.getProductById)

// POST /api/products - Create a new product
router.post('/', productsController.createProduct)

module.exports = router
