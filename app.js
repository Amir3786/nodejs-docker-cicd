
const express = require('express');

const app = express();

const PORT = process.env.PORT || 3000;

// Basic API endpoint
app.get('/', (req, res) => {
    res.status(200).json({
        message: 'Welcome! Automatic CI/CD deployment is working!',
        application: 'Express API',
        status: 'Running'
    });
});

// Health-check endpoint
app.get('/health', (req, res) => {
    res.status(200).json({
        status: 'healthy',
        uptime: process.uptime()
    });
});

// Start the server only when this file is executed directly
if (require.main === module) {
    app.listen(PORT, '0.0.0.0', () => {
        console.log(`Server is running on port ${PORT}`);
    });
}

// Export the Express application for automated testing
module.exports = app;

