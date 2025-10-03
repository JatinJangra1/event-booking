const express = require('express');
const router = express.Router();

const eventTypes = [
  'Wedding',
  'Anniversary',
  'Corporate Event',
  'Birthday Party',
  'Engagement',
  'Reception',
  'Conference',
  'Seminar',
  'Product Launch',
  'Other Party'
];


router.get('/', (req, res) => {
  res.json({
    success: true,
    data: eventTypes
  });
});

module.exports = router;