const express = require('express');
const cors = require('cors');
const mongoose = require('mongoose');
const path = require('path');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;
const MONGODB_URI = process.env.MONGODB_URI || 'mongodb://localhost:27017/dressify';

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.static('public'));

// MongoDB Connection
mongoose.connect(MONGODB_URI)
  .then(() => {
    console.log('✅ MongoDB connected successfully to:', MONGODB_URI);
  })
  .catch((err) => {
    console.error('❌ MongoDB connection error:', err.message);
  });

// Create a Test Schema
const testSchema = new mongoose.Schema({
  name: String,
  email: String,
  message: String,
  createdAt: { type: Date, default: Date.now }
});

const TestModel = mongoose.model('Test', testSchema);

// API Routes
app.get('/api/health', (req, res) => {
  res.json({ 
    status: 'Backend is running', 
    message: 'MongoDB Connect Backend Active',
    mongodb: mongoose.connection.readyState === 1 ? 'Connected' : 'Disconnected'
  });
});

// Get all documents
app.get('/api/data', async (req, res) => {
  try {
    const data = await TestModel.find();
    res.json({
      success: true,
      count: data.length,
      data: data
    });
  } catch (error) {
    res.status(500).json({ 
      success: false, 
      error: error.message 
    });
  }
});

// Create new document
app.post('/api/data', async (req, res) => {
  try {
    const { name, email, message } = req.body;
    
    if (!name || !email || !message) {
      return res.status(400).json({
        success: false,
        error: 'Name, email, and message are required'
      });
    }

    const newData = new TestModel({
      name,
      email,
      message
    });

    await newData.save();

    res.status(201).json({
      success: true,
      message: 'Data saved successfully',
      data: newData
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// Get single document by ID
app.get('/api/data/:id', async (req, res) => {
  try {
    const data = await TestModel.findById(req.params.id);
    
    if (!data) {
      return res.status(404).json({
        success: false,
        error: 'Document not found'
      });
    }

    res.json({
      success: true,
      data: data
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// Update document
app.put('/api/data/:id', async (req, res) => {
  try {
    const { name, email, message } = req.body;

    const updatedData = await TestModel.findByIdAndUpdate(
      req.params.id,
      { name, email, message },
      { new: true }
    );

    if (!updatedData) {
      return res.status(404).json({
        success: false,
        error: 'Document not found'
      });
    }

    res.json({
      success: true,
      message: 'Data updated successfully',
      data: updatedData
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// Delete document
app.delete('/api/data/:id', async (req, res) => {
  try {
    const deletedData = await TestModel.findByIdAndDelete(req.params.id);

    if (!deletedData) {
      return res.status(404).json({
        success: false,
        error: 'Document not found'
      });
    }

    res.json({
      success: true,
      message: 'Data deleted successfully'
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
});

// Start server
app.listen(PORT, () => {
  console.log(`🚀 Server running on http://127.0.0.1:${PORT}`);
  console.log(`📡 MongoDB URI: ${MONGODB_URI}`);
  console.log(`🔌 CORS enabled for frontend access`);
});

module.exports = app;
