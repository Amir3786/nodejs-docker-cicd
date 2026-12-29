
const { test } = require('node:test');
const assert = require('node:assert');
const request = require('supertest');

const app = require('../app');

// Test 1: Basic API endpoint
test('GET / should return welcome message', async () => {
    const response = await request(app).get('/');

    assert.strictEqual(response.status, 200);
    assert.strictEqual(
        response.body.message,
        'Welcome to our Node.js Docker CI/CD project!'
    );
    assert.strictEqual(response.body.application, 'Express API');
    assert.strictEqual(response.body.status, 'Running');
});

// Test 2: Health-check endpoint
test('GET /health should return healthy status', async () => {
    const response = await request(app).get('/health');

    assert.strictEqual(response.status, 200);
    assert.strictEqual(response.body.status, 'healthy');
    assert.strictEqual(typeof response.body.uptime, 'number');
});
