const express = require('express');
const router = express.Router();
const userCtrl = require('../controllers/userController');
// Corrected import to destructure the 'protect' function
const { protect } = require('../middleware/authMiddleware');
const multer = require('multer');
const path = require('path');

const storage = multer.diskStorage({
  destination: (req, file, cb) => cb(null, 'uploads/'),
  filename: (req, file, cb) => cb(null, Date.now() + path.extname(file.originalname))
});
const upload = multer({ storage, limits: { fileSize: 5 * 1024 * 1024 } });

// Corrected usage of middleware from 'auth' to 'protect'
router.get('/profile', protect, userCtrl.getProfile);
router.post('/upload-avatar', protect, upload.single('avatar'), userCtrl.uploadAvatar);

// Corrected the typo from 'Exports' to 'exports'
module.exports = router;