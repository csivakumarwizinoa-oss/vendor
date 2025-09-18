// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_navigation/src/routes/transitions_type.dart';
// import '../../../features/Home/Home_services/views/hsbottombar.dart';
// import '../../../features/Home/food_grocery_dineout/food/foodAndgrocery.dart';
// import '../../../features/Home/market_place/market.dart';
// import '../../../features/Home/market_place/market_home.dart';
// import '../../themes/AppColors.dart';


// class ServiceGrid extends StatelessWidget {
//   const ServiceGrid({super.key});

//   final List<Map<String, dynamic>> services = const [
//     {
//       "title": "MARKET PLACE",
//       "subtitle": "Instant Delivery",
//       "tagText": "30 Mins",
//       "discount": "",
//       "imagePath": "assets/images/market.png",
//     },
//     {
//       "title": "FOOD & GROCERY",
//       "subtitle": "Food & Grocery For You",
//       "tagText": "",
//       "discount": "Upto 70%",
//       "imagePath": "assets/images/food_groc.png",
//     },
//     {
//       "title": "RIDES",
//       "subtitle": "Rides For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 70%",
//       "imagePath": "assets/images/pickup.png",
//       "isNew": true,
//     },
//     {
//       "title": "PICKUP TRUCK",
//       "subtitle": "Pickup For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 70%",
//       "imagePath": "assets/images/truck.png",
//     },
//     {
//       "title": "HOME SERVICES",
//       "subtitle": "Home Services ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 60%",
//       "imagePath": "assets/images/service.png",
//     },
//     {
//       "title": "USED CARS",
//       "subtitle": "Used For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 60%",
//       "imagePath": "assets/images/cars2.png",
//       "isNew": true,
//     },
//     {
//       "title": "LAUNDRY",
//       "subtitle": "Laundry For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 70%",
//       "imagePath": "assets/images/laundry.png",
//       "isNew": true,
//     },
//     {
//       "title": "VEHICLE SERVICES",
//       "subtitle": "Vehicle For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 50%",
//       "imagePath": "assets/images/mechanic.png",
//     },
//     {
//       "title": "SEND PARCEL",
//       "subtitle": "Cosmetic For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 70%",
//       "imagePath": "assets/images/parcel.png",
//     },
//     {
//       "title": "PET CARE",
//       "subtitle": "Charity For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 50%",
//       "imagePath": "assets/images/pet_care.png",
//       "isComingSoon": true,
//     },
//     {
//       "title": "EXPLORE MORE",
//       "subtitle": "Categories ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 50%",
//       "imagePath": "assets/images/explore.png",
//     },
//     {
//       "title": "CHARITY",
//       "subtitle": "Charity For You ❤️ On Time",
//       "tagText": "",
//       "discount": "Upto 50%",
//       "imagePath": "assets/images/charity.png",
//       "isComingSoon": true,
//     },
//   ];
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     final isTablet = screenWidth > 600 && screenWidth <= 1024;
//     final isDesktop = screenWidth > 1024;

//     final scale = isDesktop
//         ? 1.4
//         : isTablet
//         ? 1.2
//         : 1.0;

//     final List<Map<String, dynamic>> evenServices = [];
//     final List<Map<String, dynamic>> oddServices = [];

//     for (int i = 0; i < services.length; i++) {
//       if (i % 2 == 0) {
//         evenServices.add(services[i]);
//       } else {
//         oddServices.add(services[i]);
//       }
//     }

//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               child: Column(
//                 children: [
//                   buildServiceCard(evenServices[0], true, screenWidth, screenHeight, scale),
//                   const SizedBox(height: 8.0),
//                   for (int i = 1; i < evenServices.length; i++)
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 8.0),
//                       child: buildServiceCard(evenServices[i], false, screenWidth, screenHeight, scale),
//                     ),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 8.0),
//             Expanded(
//               child: Column(
//                 children: [
//                   if (oddServices.isNotEmpty)
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 8.0),
//                       child: buildServiceCard(oddServices[0], true, screenWidth, screenHeight, scale),
//                     ),
//                   for (int i = 1; i < oddServices.length; i++)
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 8.0),
//                       child: buildServiceCard(oddServices[i], false, screenWidth, screenHeight, scale),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }


//   Widget buildServiceCard(Map<String, dynamic> service, bool isFirstCard, double screenWidth, double screenHeight, double scale) {
//     final double cardWidth = screenWidth * 0.48;
//     final double cardHeight = isFirstCard ? screenHeight * 0.20 * scale : screenHeight * 0.13 * scale;
//     final double imageSize = isFirstCard ? cardWidth * 0.72 : cardWidth * 0.4;
//     final double imageLeft = cardWidth - imageSize - 9;
//     final double imageTop = cardHeight - imageSize - 5;
//     final double firstImageTop = cardHeight - imageSize - 4;

//     VoidCallback? onTap;
//     if (service['title'] == 'FOOD & GROCERY') {
//       onTap = () {
//         Get.to(() => const FoodAndGrocery(),
//             transition: Transition.rightToLeft,
//             duration: const Duration(milliseconds: 500));
//       };
//     }
//     else if (service['title'] == 'HOME SERVICES') {
//       onTap = () {
//         Get.to(() => const Hsbottombar(),
//             transition: Transition.rightToLeft,
//             duration: const Duration(milliseconds: 500));
//       };
//     }
//     else if (service['title'] == 'MARKET PLACE') {
//       onTap = () {
//         Get.to(() => const MarketPlace(),
//             transition: Transition.rightToLeft,
//             duration: const Duration(milliseconds: 500));
//       };
//     }
//     return Directionality(
//       textDirection: TextDirection.ltr,
//       child: GestureDetector(
//         onTap: onTap,
//         child: Stack(
//           clipBehavior: Clip.none,
//           children: [
//             Container(
//               height: cardHeight,
//               width: cardWidth,
//               child: Card(
//                 elevation: 1,
//                 shadowColor: const Color(0xFFFDCECF),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//                 child: Padding(
//                   padding: EdgeInsets.only(left: 8.0 * scale, top: 8.0 * scale, right: 8.0 * scale),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       if (service['isComingSoon'] == true) SizedBox(height: 10 * scale),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               service['title'],
//                               style: TextStyle(
//                                 fontSize: 14 * scale,
//                                 fontFamily: 'poppins-semi-bold',
//                                 color: Colors.black87
//                               ),
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                           if (service['isNew'] == true)
//                             Padding(
//                               padding: EdgeInsets.all(8.0 * scale),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   gradient: AppColors.primaryGradient,
//                                   borderRadius: BorderRadius.circular(5),
//                                 ),
//                                 child: Padding(
//                                   padding: EdgeInsets.symmetric(horizontal: 8.0 * scale, vertical: 3.0 * scale),
//                                   child: Text(
//                                     "NEW",
//                                     style: TextStyle(
//                                       fontSize: 10 * scale,
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                         ],
//                       ),
//                       SizedBox(height: 5 * scale),
//                       Text(
//                         service['subtitle'],
//                         style: TextStyle(
//                           fontSize: 8 * scale,
//                           color: Colors.grey,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 8 * scale),
//                       if (isFirstCard && service['tagText'].isNotEmpty)
//                         Container(
//                           height: 30 * scale,
//                           width: 80 * scale,
//                           decoration: BoxDecoration(
//                             border: Border.all(color: Colors.red),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.flash_on, color: Colors.red, size: 16 * scale),
//                               SizedBox(width: 4 * scale),
//                               Text(
//                                 service['tagText'],
//                                 style: TextStyle(fontSize: 10 * scale),
//                               ),
//                             ],
//                           ),
//                         )
//                       else if (service['discount'].isNotEmpty)
//                         Container(
//                           height: 20 * scale,
//                           width: 60 * scale,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFFFE5E6),
//                             borderRadius: BorderRadius.circular(40),
//                           ),
//                           child: Center(
//                             child: Text(
//                               service['discount'],
//                               style: TextStyle(
//                                 fontSize: 8 * scale,
//                                 color: const Color(0xFFDE3033),
//                               ),
//                             ),
//                           ),
//                         ),
//                       if (isFirstCard) const Spacer(),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             Positioned(
//               top: isFirstCard ? firstImageTop : imageTop,
//               left: imageLeft,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(20),
//                 child: Image.asset(
//                   service['imagePath'],
//                   fit: BoxFit.cover,
//                   width: imageSize,
//                   height: imageSize,
//                 ),
//               ),
//             ),
//             if (service['isComingSoon'] == true)
//               Positioned(
//                 right: 2,
//                 top: 2,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10)),
//                     gradient: AppColors.primaryGradient,
//                   ),
//                   padding: EdgeInsets.symmetric(horizontal: 8.0 * scale, vertical: 3.0 * scale),
//                   child: Text(
//                     "Coming soon",
//                     style: TextStyle(color: Colors.white, fontSize: 10 * scale),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }