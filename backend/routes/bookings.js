// const express = require('express');
// const router = express.Router();
// const Booking = require('../models/Booking');
// const { protect } = require('../middleware/authMiddleware'); // Import middleware

// // Create a new booking for the logged-in user
// router.post('/', protect, async (req, res) => {
//   try {
//     const booking = new Booking({
//       ...req.body,
//       user: req.user.id // Associate booking with logged-in user
//     });
//     await booking.save();
    
//     res.status(201).json({
//       success: true,
//       message: 'Booking request submitted successfully',
//       data: booking
//     });
//   } catch (error) {
//     res.status(400).json({
//       success: false,
//       message: 'Error creating booking',
//       error: error.message
//     });
//   }
// });

// // Get all bookings for the LOGGED-IN USER
// router.get('/my-bookings', protect, async (req, res) => {
//   try {
//     const bookings = await Booking.find({ user: req.user.id }).sort({ createdAt: -1 });
//     res.json({
//       success: true,
//       data: bookings
//     });
//   } catch (error) {
//     res.status(500).json({
//       success: false,
//       message: 'Error fetching bookings',
//       error: error.message
//     });
//   }
// });

// // Get a specific booking by ID (ensuring it belongs to the user)
// router.get('/:id', protect, async (req, res) => {
//   try {
//     const booking = await Booking.findById(req.params.id);

//     if (!booking || booking.user.toString() !== req.user.id) {
//       return res.status(404).json({
//         success: false,
//         message: 'Booking not found'
//       });
//     }
//     res.json({
//       success: true,
//       data: booking
//     });
//   } catch (error) {
//     res.status(500).json({
//       success: false,
//       message: 'Error fetching booking',
//       error: error.message
//     });
//   }
// });

// // Update booking status (ensuring it belongs to the user)
// router.patch('/:id/status', protect, async (req, res) => {
//   try {
//     const booking = await Booking.findOne({ _id: req.params.id, user: req.user.id });
    
//     if (!booking) {
//       return res.status(404).json({
//         success: false,
//         message: 'Booking not found or you are not authorized'
//       });
//     }

//     const updatedBooking = await Booking.findByIdAndUpdate(
//         req.params.id,
//         { status: req.body.status },
//         { new: true, runValidators: true }
//     );
    
//     res.json({
//       success: true,
//       message: 'Booking status updated successfully',
//       data: updatedBooking
//     });
//   } catch (error) {
//     res.status(400).json({
//       success: false,
//       message: 'Error updating booking status',
//       error: error.message
//     });
//   }
// });

// module.exports = router;

const express = require('express');
const router = express.Router();
const Booking = require('../models/Booking');
const { protect } = require('../middleware/authMiddleware');

// --- DEBUGGING LOG ---
console.log('✅ Bookings route file loaded successfully with correct route order.');

// --- CORRECTED ROUTE ORDER ---

// ✅ SPECIFIC route for a user's bookings.
router.get('/my-bookings', protect, async (req, res) => {
  // --- NEW DEBUGGING LOG ---
  console.log('--- CORRECT ROUTE: /my-bookings was hit! ---');
  try {
    const bookings = await Booking.find({ user: req.user.id }).sort({ createdAt: -1 });
    res.json({
      success: true,
      data: bookings // This correctly sends an array
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Error fetching bookings',
      error: error.message
    });
  }
});

// ✅ DYNAMIC route for a single booking by ID.
router.get('/:id', protect, async (req, res) => {
  // --- NEW DEBUGGING LOG ---
  console.log(`--- WRONG ROUTE: /:id was hit with id: "${req.params.id}" ---`);
  try {
    const booking = await Booking.findById(req.params.id);

    // Ensure booking exists and belongs to the user
    if (!booking || booking.user.toString() !== req.user.id) {
      return res.status(404).json({
        success: false,
        message: 'Booking not found'
      });
    }
    res.json({
      success: true,
      data: booking // This correctly sends a single object
    });
  } catch (error) {
    // Handle cases where the ID is not a valid format
    if (error.name === 'CastError') {
       return res.status(400).json({ success: false, message: 'Invalid booking ID format' });
    }
    res.status(500).json({
      success: false,
      message: 'Error fetching booking',
      error: error.message
    });
  }
});


// POST route to create a new booking
router.post('/', protect, async (req, res) => {
  try {
    const booking = new Booking({
      ...req.body,
      user: req.user.id 
    });
    await booking.save();
    
    res.status(201).json({
      success: true,
      message: 'Booking request submitted successfully',
      data: booking
    });
  } catch (error) {
    res.status(400).json({
      success: false,
      message: 'Error creating booking',
      error: error.message
    });
  }
});


// PATCH route to update booking status
router.patch('/:id/status', protect, async (req, res) => {
  try {
    const booking = await Booking.findOne({ _id: req.params.id, user: req.user.id });
    
    if (!booking) {
      return res.status(404).json({
        success: false,
        message: 'Booking not found or you are not authorized'
      });
    }

    const updatedBooking = await Booking.findByIdAndUpdate(
        req.params.id,
        { status: req.body.status },
        { new: true, runValidators: true }
    );
    
    res.json({
      success: true,
      message: 'Booking status updated successfully',
      data: updatedBooking
    });
  } catch (error) {
    res.status(400).json({
      success: false,
      message: 'Error updating booking status',
      error: error.message
    });
  }
});

// Corrected export statement
module.exports = router;

