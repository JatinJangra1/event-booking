const User = require('../models/User');
const cloudinary = require('../utils/cloudinary');
const fs = require('fs');

exports.getProfile = async (req, res) => {
  // Corrected req.user._id to req.user.id
  const user = await User.findById(req.user.id);
  res.json({ user });
};

exports.uploadAvatar = async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ message: 'No file uploaded' });
    
    const result = await cloudinary.uploader.upload(req.file.path, { folder: 'app_users' });
    fs.unlinkSync(req.file.path);

    // Corrected req.user._id to req.user.id
    const user = await User.findById(req.user.id);
    user.avatar = result.secure_url;
    await user.save();

    res.json({ message: 'Avatar uploaded', avatar: result.secure_url });
  } catch (err) {
    console.error(err); // Added logging for easier debugging
    res.status(500).json({ message: 'Upload failed' });
  }
};