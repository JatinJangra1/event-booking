// // // import 'package:flutter/material.dart';
// // // import 'package:provider/provider.dart';
// // // import '../models/category.dart';
// // // import '../providers/auth_provider.dart';

// // // // This is your category-based home screen, now integrated
// // // class HomeScreen extends StatelessWidget {
// // //   const HomeScreen({super.key});

// // //   final List<Category> categories = const [
// // //      Category(id: '1', name: 'Travel & Stay', icon: '🏨', color: Colors.blue,),
// // //      Category(id: '2', name: 'Banquets & Venues', icon: '🎪', color: Colors.green,),
// // //      Category(id: '3', name: 'Retail', icon: '🛍️', color: Colors.orange,),
// // //      Category(id: '4', name: 'Catering', icon: '🍽️', color: Colors.purple,),
// // //      Category(id: '5', name: 'Photography', icon: '📸', color: Colors.pink,),
// // //      Category(id: '6', name: 'Entertainment', icon: '🎭', color: Colors.teal,),
// // //   ];

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: const Text('Event Planner'),
// // //         actions: [
// // //           // Button to navigate to the user's bookings list
// // //           IconButton(
// // //             icon: const Icon(Icons.event_note),
// // //             tooltip: 'My Bookings',
// // //             onPressed: () {
// // //               Navigator.of(context).pushNamed('/my-bookings');
// // //             },
// // //           ),
// // //           // Logout button
// // //           IconButton(
// // //             icon: const Icon(Icons.logout),
// // //             tooltip: 'Logout',
// // //             onPressed: () {
// // //               // Use listen: false in callbacks
// // //               Provider.of<AuthProvider>(context, listen: false).logout();
// // //               Navigator.of(context).pushReplacementNamed('/login');
// // //             },
// // //           ),
// // //         ],
// // //       ),
// // //       body: Padding(
// // //         padding: const EdgeInsets.all(16.0),
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [
// // //             Text(
// // //               'Select a Category',
// // //               style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
// // //             ),
// // //             const SizedBox(height: 20),
// // //             Expanded(
// // //               child: GridView.builder(
// // //                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // //                   crossAxisCount: 2,
// // //                   crossAxisSpacing: 16,
// // //                   mainAxisSpacing: 16,
// // //                   childAspectRatio: 1.2,
// // //                 ),
// // //                 itemCount: categories.length,
// // //                 itemBuilder: (context, index) {
// // //                   return _buildCategoryCard(categories[index], context);
// // //                 },
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   Widget _buildCategoryCard(Category category, BuildContext context) {
// // //     return Card(
// // //       elevation: 4,
// // //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// // //       child: InkWell(
// // //         onTap: () {
// // //           if (category.name == 'Banquets & Venues') {
// // //             Navigator.pushNamed(context, '/create-booking');
// // //           } else {
// // //              ScaffoldMessenger.of(context).showSnackBar(
// // //               SnackBar(content: Text('${category.name} is coming soon!')),
// // //             );
// // //           }
// // //         },
// // //         borderRadius: BorderRadius.circular(15),
// // //         child: Column(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             Text(category.icon, style: const TextStyle(fontSize: 40)),
// // //             const SizedBox(height: 10),
// // //             Padding(
// // //               padding: const EdgeInsets.symmetric(horizontal: 8.0),
// // //               child: Text(
// // //                 category.name,
// // //                 style: const TextStyle(
// // //                   fontSize: 16,
// // //                   fontWeight: FontWeight.w600,
// // //                 ),
// // //                 textAlign: TextAlign.center,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }


// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import '../models/category.dart';
// // import '../providers/auth_provider.dart';

// // // Your new, redesigned Home Screen
// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     // We'll create a new Category model that includes an image
// //     final List<Category> categories = [
// //       Category(
// //         id: '1',
// //         name: 'Travel & Stay',
// //         icon: Icons.hotel, // Placeholder icon
// //         imageUrl: 'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389300/travel_wfrfaw.jpg',
// //       ),
// //       Category(
// //         id: '2',
// //         name: 'Banquets & Venues',
// //         icon: Icons.celebration, // Placeholder icon
// //         imageUrl: 'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389349/banquet_urcc0c.jpg',
// //       ),
// //       Category(
// //         id: '3',
// //         name: 'Retail stores & Shops',
// //         icon: Icons.store, // Placeholder icon
// //         imageUrl: 'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389399/retail_bhqmlz.jpg',
// //       ),
// //     ];

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF0F4F8),
// //       appBar: const _CustomAppBar(),
// //       body: SingleChildScrollView(
// //         child: Padding(
// //           padding: const EdgeInsets.all(16.0),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const _PlanCard(),
// //               const SizedBox(height: 20),
// //               const _SearchBar(),
// //               const SizedBox(height: 20),
// //               Text(
// //                 'Categories',
// //                 style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
// //               ),
// //               const SizedBox(height: 30),
// //               ListView.separated(
// //                 itemCount: categories.length,
// //                 shrinkWrap: true,
// //                 physics: const NeverScrollableScrollPhysics(),
// //                 itemBuilder: (context, index) {
// //                   return _CategoryCard(category: categories[index]);
// //                 },
// //                 separatorBuilder: (context, index) => const SizedBox(height: 16),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // Custom AppBar to match the design
// // class _CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
// //   const _CustomAppBar();

// //   @override
// //   Widget build(BuildContext context) {
// //     return AppBar(
// //       backgroundColor: const Color(0xFF2A3A7D),
// //       elevation: 0,
// //       title: Row(
// //         children: [
// //           const CircleAvatar(
// //             backgroundColor: Colors.green,
// //             child: Text('S', style: TextStyle(color: Colors.white)),
// //           ),
// //           const SizedBox(width: 12),
// //           Text(
// //             'Raghav Sharma', // Replace with dynamic user name
// //             style: Theme.of(context).textTheme.titleMedium?.copyWith(
// //                   color: Colors.white,
// //                   fontWeight: FontWeight.bold,
// //                 ),
// //           ),
// //         ],
// //       ),
// //       actions: [
// //         IconButton(
// //           icon: const Icon(Icons.notifications_none, color: Colors.white),
// //           onPressed: () {
// //             // Handle notification tap
// //           },
// //         ),
// //         IconButton(
// //           icon: const Icon(Icons.logout, color: Colors.white),
// //           tooltip: 'Logout',
// //           onPressed: () {
// //             Provider.of<AuthProvider>(context, listen: false).logout();
// //           },
// //         ),
// //       ],
// //     );
// //   }

// //   @override
// //   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// // }

// // // Widget for the "Free plan" card
// // class _PlanCard extends StatelessWidget {
// //   const _PlanCard();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: const Color(0xFF2A3A7D),
// //         borderRadius: BorderRadius.circular(12),
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //             children: [
// //               const Text(
// //                 'Free plan',
// //                 style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
// //               ),
// //               Container(
// //                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white.withOpacity(0.2),
// //                   borderRadius: BorderRadius.circular(20),
// //                 ),
// //                 child: const Row(
// //                   children: [
// //                     Icon(Icons.confirmation_number, color: Colors.white, size: 16),
// //                     SizedBox(width: 4),
// //                     Text('Bid left: 3', style: TextStyle(color: Colors.white)),
// //                   ],
// //                 ),
// //               )
// //             ],
// //           ),
// //           const SizedBox(height: 8),
// //           Text(
// //             'You have 3 bids left. Upgrade now to Bid more.',
// //             style: TextStyle(color: Colors.white.withOpacity(0.8)),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // Widget for the search bar
// // class _SearchBar extends StatelessWidget {
// //   const _SearchBar();

// //   @override
// //   Widget build(BuildContext context) {
// //     return TextField(
// //       decoration: InputDecoration(
// //         hintText: 'Search',
// //         prefixIcon: const Icon(Icons.search, color: Colors.grey),
// //         filled: true,
// //         fillColor: Colors.white,
// //         border: OutlineInputBorder(
// //           borderRadius: BorderRadius.circular(12),
// //           borderSide: BorderSide.none,
// //         ),
// //         contentPadding: EdgeInsets.zero,
// //       ),
// //     );
// //   }
// // }

// // // Widget for the category cards with images
// // class _CategoryCard extends StatelessWidget {
// //   final Category category;

// //   const _CategoryCard({required this.category});

// //   @override
// //   Widget build(BuildContext context) {
// //     return GestureDetector(
// //       onTap: () {
// //         if (category.name == 'Banquets & Venues') {
// //           Navigator.pushNamed(context, '/create-booking');
// //         } else {
// //           ScaffoldMessenger.of(context).showSnackBar(
// //             SnackBar(content: Text('${category.name} is coming soon!')),
// //           );
// //         }
// //       },
// //       child: Container(
// //         decoration: BoxDecoration(
// //           color: Colors.white,
// //           borderRadius: BorderRadius.circular(12),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.grey.withOpacity(0.1),
// //               spreadRadius: 2,
// //               blurRadius: 5,
// //               offset: const Offset(0, 3),
// //             ),
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             ClipRRect(
// //               borderRadius: const BorderRadius.only(
// //                 topLeft: Radius.circular(12),
// //                 topRight: Radius.circular(12),
// //               ),
// //               child: Image.network(
// //                 category.imageUrl,
// //                 height: 150,
// //                 width: double.infinity,
// //                 fit: BoxFit.cover,
// //                 errorBuilder: (context, error, stackTrace) =>
// //                     const Icon(Icons.error, size: 150),
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.all(12.0),
// //               child: Row(
// //                 children: [
// //                   Icon(category.icon, color: Theme.of(context).primaryColor),
// //                   const SizedBox(width: 8),
// //                   Text(
// //                     category.name,
// //                     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }





// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/category.dart';
// import '../providers/auth_provider.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Access the user's data from AuthProvider to make the UI dynamic
//     final user = Provider.of<AuthProvider>(context, listen: false).user;
//     final userName = user?.name ?? 'Guest';
//     final userInitial = userName.isNotEmpty ? userName[0].toUpperCase() : 'G';

//     return Scaffold(
//       backgroundColor: const Color(0xFFF0F4F8),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2A3A7D),
//         elevation: 0,
//         // The title is now a custom Row to display the user's info
//         title: Row(
//           children: [
//             CircleAvatar(
//               backgroundColor: Colors.green,
//               child: Text(userInitial, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//             ),
//             const SizedBox(width: 12),
//             Text(
//               userName,
//               style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//             ),
//           ],
//         ),
//         actions: [
//           // Notification button with added functionality
//           IconButton(
//             icon: const Icon(Icons.notifications_none, color: Colors.white),
//             onPressed: () {
//               // Show a snackbar message when tapped
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Notifications are coming soon!')),
//               );
//             },
//           ),
//           // Logout button with added functionality
//           IconButton(
//             icon: const Icon(Icons.logout, color: Colors.white),
//             tooltip: 'Logout',
//             onPressed: () {
//               // Call the logout method from the provider
//               Provider.of<AuthProvider>(context, listen: false).logout();
//               // Navigate back to the login screen, ensuring the user cannot go back
//               Navigator.of(context).pushReplacementNamed('/login');
//             },
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const _PlanCard(),
//               const SizedBox(height: 20),
//               const _SearchBar(),
//               const SizedBox(height: 20),
//               Text(
//                 'Categories',
//                 style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 16),
//               const _CategoryList(), // Extracted category list to a separate widget
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Widget for the "Free plan" card
// class _PlanCard extends StatelessWidget {
//   const _PlanCard();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: const Color(0xFF2A3A7D),
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Free plan',
//                 style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.confirmation_number, color: Colors.white, size: 16),
//                     SizedBox(width: 4),
//                     Text('Bid left: 3', style: TextStyle(color: Colors.white)),
//                   ],
//                 ),
//               )
//             ],
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'You have 3 bids left. Upgrade now to Bid more.',
//             style: TextStyle(color: Colors.white.withOpacity(0.8)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Widget for the search bar
// class _SearchBar extends StatelessWidget {
//   const _SearchBar();

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       decoration: InputDecoration(
//         hintText: 'Search',
//         prefixIcon: const Icon(Icons.search, color: Colors.grey),
//         filled: true,
//         fillColor: Colors.white,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//         contentPadding: EdgeInsets.zero,
//       ),
//     );
//   }
// }

// // Widget for the list of category cards
// class _CategoryList extends StatelessWidget {
//   const _CategoryList();

//   @override
//   Widget build(BuildContext context) {
//     // We'll create a new Category model that includes an image
//     final List<Category> categories = [
//       Category(
//         id: '1',
//         name: 'Travel & Stay',
//         icon: Icons.hotel, // Placeholder icon
//         imageUrl: 'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389300/travel_wfrfaw.jpg',
//       ),
//       Category(
//         id: '2',
//         name: 'Banquets & Venues',
//         icon: Icons.celebration, // Placeholder icon
//         imageUrl: 'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389349/banquet_urcc0c.jpg',
//       ),
//       Category(
//         id: '3',
//         name: 'Retail stores & Shops',
//         icon: Icons.store, // Placeholder icon
//         imageUrl: 'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389399/retail_bhqmlz.jpg',
//       ),
//     ];

//     return ListView.separated(
//       itemCount: categories.length,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemBuilder: (context, index) {
//         return _CategoryCard(category: categories[index]);
//       },
//       separatorBuilder: (context, index) => const SizedBox(height: 16),
//     );
//   }
// }

// // Widget for the category cards with images
// class _CategoryCard extends StatelessWidget {
//   final Category category;

//   const _CategoryCard({required this.category});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (category.name == 'Banquets & Venues') {
//           Navigator.pushNamed(context, '/create-booking');
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('${category.name} is coming soon!')),
//           );
//         }
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.1),
//               spreadRadius: 2,
//               blurRadius: 5,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ClipRRect(
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(12),
//                 topRight: Radius.circular(12),
//               ),
//               child: Image.network(
//                 category.imageUrl,
//                 height: 180,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) => const Center(
//                   child: Icon(Icons.error, size: 50, color: Colors.red),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Row(
//                 children: [
//                   Icon(category.icon, color: Theme.of(context).primaryColor),
//                   const SizedBox(width: 8),
//                   Text(
//                     category.name,
//                     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../providers/auth_provider.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> bookings = [];
  bool isLoading = false;

  Future<void> loadBookings() async {
    setState(() => isLoading = true);
    try {
      final data = await ApiService.get("bookings/my-bookings");
      setState(() {
        bookings = List<Map<String, dynamic>>.from(data);
      });
    } catch (e) {
      debugPrint("Error fetching bookings: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to load bookings")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showBookingDialog() async {
    await loadBookings();
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("My Bookings"),
        content: SizedBox(
          width: double.maxFinite,
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : bookings.isEmpty
                  ? const Text("No bookings found.")
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: bookings.length,
                      itemBuilder: (context, index) {
                        final booking = bookings[index];
                        return ListTile(
                          leading: const Icon(Icons.event),
                          title: Text(booking['eventName'] ?? "Unknown Event"),
                          subtitle: Text(booking['date'] ?? ""),
                        );
                      },
                    ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context, listen: false).user;
    final userName = user?.name ?? 'Guest';
    final userInitial = userName.isNotEmpty ? userName[0].toUpperCase() : 'G';

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A3A7D),
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.green,
              child: Text(
                userInitial,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              userName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        actions: [
          // 🔔 Notification button now fetches bookings
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: showBookingDialog,
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PlanCard(),
              const SizedBox(height: 20),
              _SearchBar(),
              const SizedBox(height: 20),
              const Text(
                "Categories",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              _CategoryList(),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------
// Widgets
// ---------------------------

// Widget for the "Free plan" card
class _PlanCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2A3A7D),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Free plan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.confirmation_number,
                        color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text('Bid left: 3',
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'You have 3 bids left. Upgrade now to Bid more.',
            style: TextStyle(color: Colors.white.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }
}

// Widget for the search bar
class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}

// Widget for the list of category cards
class _CategoryList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<Category> categories = [
      Category(
        id: '1',
        name: 'Travel & Stay',
        icon: Icons.hotel,
        imageUrl:
            'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389300/travel_wfrfaw.jpg',
      ),
      Category(
        id: '2',
        name: 'Banquets & Venues',
        icon: Icons.celebration,
        imageUrl:
            'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389349/banquet_urcc0c.jpg',
      ),
      Category(
        id: '3',
        name: 'Retail stores & Shops',
        icon: Icons.store,
        imageUrl:
            'https://res.cloudinary.com/dk8td64h6/image/upload/v1759389399/retail_bhqmlz.jpg',
      ),
    ];

    return ListView.separated(
      itemCount: categories.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _CategoryCard(category: categories[index]);
      },
      separatorBuilder: (context, index) => const SizedBox(height: 16),
    );
  }
}

// Widget for the category cards with images
class _CategoryCard extends StatelessWidget {
  final Category category;

  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (category.name == 'Banquets & Venues') {
          Navigator.pushNamed(context, '/create-booking');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${category.name} is coming soon!')),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: Image.network(
                category.imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(
                        child: Icon(Icons.error,
                            size: 50, color: Colors.red)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Icon(category.icon,
                      color: Theme.of(context).primaryColor),
                  const SizedBox(width: 8),
                  Text(
                    category.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
