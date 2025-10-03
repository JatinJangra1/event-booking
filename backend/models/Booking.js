const mongoose = require('mongoose');

const bookingSchema = new mongoose.Schema({
  // Added user field to link booking to a user
  user: {
    type: mongoose.Schema.Types.ObjectId,
    required: true,
    ref: 'User'
  },
  eventType: {
    type: String,
    required: true
  },
  country: {
    type: String,
    required: true
  },
  state: {
    type: String,
    required: true
  },
  city: {
    type: String,
    required: true
  },
  eventDates: [{
    type: Date,
    required: true
  }],
  numberOfAdults: {
    type: Number,
    required: true,
    min: 1
  },
  cateringPreference: {
    type: String,
    required: true
  },
  cuisines: [{
    type: String
  }],
  budget: {
    type: Number,
    required: true,
    min: 0
  },
  responseTime: {
    type: String,
    default: '2 days'
  },
  status: {
    type: String,
    enum: ['pending', 'confirmed', 'cancelled'],
    default: 'pending'
  },
  createdAt: {
    type: Date,
    default: Date.now
  },
  updatedAt: {
    type: Date,
    default: Date.now
  }
});

// Update the updatedAt field before saving
bookingSchema.pre('save', function(next) {
  this.updatedAt = Date.now();
  next();
});

module.exports = mongoose.model('Booking', bookingSchema);