const express = require('express');
const router = express.Router();

// Mock data for countries
const countries = [
  { id: 1, name: 'India', code: 'IN' },
  { id: 2, name: 'China', code: 'CN' },
  { id: 3, name: 'Japan', code: 'JP' },
  { id: 4, name: 'Russia', code: 'RU' },
  { id: 5, name: 'United States', code: 'US' },
  { id: 6, name: 'United Kingdom', code: 'GB' },
  { id: 7, name: 'Germany', code: 'DE' },
  { id: 8, name: 'France', code: 'FR' }
];

// Get all countries
router.get('/', (req, res) => {
  res.json({
    success: true,
    data: countries
  });
});

module.exports = router;