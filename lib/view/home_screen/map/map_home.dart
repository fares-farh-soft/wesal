import 'dart:convert';
// import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wesal_app/core/assets_color_manager/assets_color_manager.dart';
import 'package:wesal_app/core/assets_image_manager/assets_image_manager.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';
import 'package:wesal_app/core/style_font_manager/assets_style_text_manager.dart';
import 'package:wesal_app/core_widget/button_align_custom/button_align_custom.dart';
import 'package:wesal_app/core_widget/transport_option/transport_option.dart';
import 'package:wesal_app/view/home/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:wesal_app/view/home_screen/home_screen.dart';

// import 'dart:async';
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;

// class Mapg extends StatefulWidget {
//   const Mapg({super.key});

//   @override
//   State<Mapg> createState() => _MapState();
// }

// class _MapState extends State<Mapg> {
//   late final LiveRoutingController ctrl;

//   final LatLng myStart = const LatLng(21.422487, 39.826206);
//   // final LatLng friendStart = const LatLng(21.423800, 39.827900);

//   @override
//   void initState() {
//     super.initState();

//     ctrl = LiveRoutingController(
//       directions: DirectionsService("AIzaSyD5t_xWoCnG3TAAjcKoGHxLbTNCfXmfguY"),
//     );

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ctrl.updateMyLocation(myStart);
//       // ctrl.updateTargetLocation(friendStart);
//     });
//   }

//   GoogleMapController? mapController;
//   Set<Marker> _markers = {}; // هنا بتخزن الماركرز

//   Future<bool> _handleLocationPermission() async {
//     GoogleMapController? mapController;
//     bool serviceEnabled;
//     LocationPermission permission;

//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) return false;

//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) return false;
//     }

//     if (permission == LocationPermission.deniedForever) return false;

//     return true;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: ctrl,
//       builder: (_, __) {
//         final my = ctrl.myLoc ?? myStart;
//         return Scaffold(
//           body: SafeArea(
//             child: Stack(
//               children: [
//                 GoogleMap(
//                   onMapCreated: (controller) {
//                     mapController = controller;
//                   },

//                   myLocationEnabled: true, // يفعّل زرار النقطة الزرقاء
//                   myLocationButtonEnabled: false,
//                   initialCameraPosition: CameraPosition(target: my, zoom: 17),
//                   mapType: MapType.hybrid,
//                   polylines: ctrl.polylines,
//                   markers: _markers,

//                   zoomControlsEnabled: false,

//                   // markers: {

//                   //   if (ctrl.myLoc != null)
//                   //     Marker(
//                   //       markerId: const MarkerId('me'),
//                   //       position: ctrl.myLoc!,
//                   //     ),
//                   //   if (ctrl.targetLoc != null)
//                   //     Marker(
//                   //       markerId: const MarkerId('friend'),
//                   //       position: ctrl.targetLoc!,
//                   //     ),
//                   // },

//                   // onMapCreated: (controller) {
//                   //   controller.animateCamera(
//                   //     CameraUpdate.newCameraPosition(
//                   //       CameraPosition(target: my, zoom: 17),
//                   //     ),
//                   //   );
//                   // },
//                 ),

//                 Positioned(
//                   bottom: 10,
//                   left: 12,
//                   right: 12,
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       IconButton(
//                         icon: CircleAvatar(
//                           child: SvgPicture.asset(
//                             ImageManager.pinIocation,
//                             height: 30.h,
//                             color: ColorManager.colorButton,
//                           ),
//                           radius: 30.r,
//                           backgroundColor: ColorManager.colorWhite,
//                         ),
//                         onPressed: () {},
//                       ),
//                       Spacer(),
//                       Column(
//                         children: [
//                           Positioned(
//                             bottom: 40,
//                             left: 20,
//                             right: 20,
//                             child: IconButton(
//                               icon: CircleAvatar(
//                                 child: SvgPicture.asset(
//                                   ImageManager.locationIcon,
//                                   height: 28.h,
//                                 ),
//                                 radius: 30.r,
//                                 backgroundColor: ColorManager.colorWhite,
//                               ),
//                               onPressed: () {
//                                 showModalBottomSheet(
//                                   context: context,
//                                   builder: (context) {
//                                     int localSelectedIndex = 0;

//                                     final List<Map<String, dynamic>>
//                                     transportOptions = [
//                                       {
//                                         "title": "سيارة",
//                                         "subtitle": "30 دقيقة",
//                                         "kl": "4 كيلو متر",
//                                         "icon": ImageManager.car,
//                                       },
//                                       {
//                                         "title": "مشي",
//                                         "subtitle": "3 دقائق",
//                                         "kl": "2 كيلو متر",
//                                         "icon": ImageManager.walks,
//                                       },
//                                     ];

//                                     return StatefulBuilder(
//                                       builder: (context, setModalState) {
//                                         return Padding(
//                                           padding: const EdgeInsets.all(16.0),
//                                           child: Column(
//                                             mainAxisSize: MainAxisSize.min,
//                                             children: [
//                                               // الوقت فوق جاي من الـ subtitle
//                                               Row(
//                                                 children: [
//                                                   IconButton(
//                                                     onPressed: () =>
//                                                         Navigator.pop(context),
//                                                     icon: const Icon(
//                                                       Icons.close,
//                                                     ),
//                                                   ),
//                                                   const Spacer(),
//                                                   Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment.end,
//                                                     children: [
//                                                       Text(
//                                                         textDirection:
//                                                             TextDirection.rtl,
//                                                         transportOptions[localSelectedIndex]["subtitle"],
//                                                         style:
//                                                             StyleTextManager.textStyle20w500Black1(
//                                                               context,
//                                                             ).copyWith(
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold,
//                                                             ),
//                                                       ),
//                                                       Text(
//                                                         textDirection:
//                                                             TextDirection.rtl,

//                                                         transportOptions[localSelectedIndex]["kl"],
//                                                         style:
//                                                             StyleTextManager.textStyle18w400Gray(
//                                                               context,
//                                                             ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                               const SizedBox(height: 16),

//                                               Row(
//                                                 children: List.generate(
//                                                   transportOptions.length,

//                                                   (index) {
//                                                     return Expanded(
//                                                       child: TransportOption(
//                                                         title:
//                                                             transportOptions[index]["title"],
//                                                         subtitle:
//                                                             transportOptions[index]["subtitle"],
//                                                         iconPath:
//                                                             transportOptions[index]["icon"],
//                                                         isSelected:
//                                                             localSelectedIndex ==
//                                                             index,
//                                                         onTap: () {
//                                                           setModalState(() {
//                                                             localSelectedIndex =
//                                                                 index;
//                                                           });
//                                                         },
//                                                       ),
//                                                     );
//                                                   },
//                                                 ),
//                                               ),

//                                               ButtonAlignCustom(
//                                                 text: TextManager.textContinue,
//                                                 bottomPadding: 0.0.h,
//                                                 TopPadding: 0.03.h,
//                                                 onPressed: () {
//                                                   // Navigator.push(
//                                                   //   context,
//                                                   //   MaterialPageRoute(
//                                                   //     builder: (context) =>
//                                                   //         HomeBottomNavBar(),
//                                                   //   ),
//                                                   // );
//                                                 },
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       },
//                                     );
//                                   },
//                                 );
//                               },
//                             ),
//                           ),
//                           IconButton(
//                             icon: CircleAvatar(
//                               child: SvgPicture.asset(
//                                 ImageManager.pinIocation,
//                                 height: 30.h,
//                                 color: ColorManager.colorButton,
//                               ),
//                               radius: 30.r,
//                               backgroundColor: ColorManager.colorWhite,
//                             ),
//                             onPressed: () {
//                               showModalBottomSheet(
//                                 context: context,
//                                 builder: (context) {
//                                   int localSelectedIndex = 0;

//                                   final List<Map<String, dynamic>>
//                                   transportOptions = [
//                                     {
//                                       "title": "سيارة",
//                                       "subtitle": "30 دقيقة",
//                                       "kl": "4 كيلو متر",
//                                       "icon": ImageManager.car,
//                                     },
//                                     {
//                                       "title": "مشي",
//                                       "subtitle": "3 دقائق",
//                                       "kl": "2 كيلو متر",
//                                       "icon": ImageManager.walks,
//                                     },
//                                   ];

//                                   return StatefulBuilder(
//                                     builder: (context, setModalState) {
//                                       return Padding(
//                                         padding: const EdgeInsets.all(16.0),
//                                         child: Column(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             // الوقت فوق جاي من الـ subtitle
//                                             Row(
//                                               children: [
//                                                 IconButton(
//                                                   onPressed: () =>
//                                                       Navigator.pop(context),
//                                                   icon: const Icon(Icons.close),
//                                                 ),
//                                                 const Spacer(),
//                                                 Column(
//                                                   crossAxisAlignment:
//                                                       CrossAxisAlignment.end,
//                                                   children: [
//                                                     Text(
//                                                       textDirection:
//                                                           TextDirection.rtl,
//                                                       transportOptions[localSelectedIndex]["subtitle"],
//                                                       style:
//                                                           StyleTextManager.textStyle20w500Black1(
//                                                             context,
//                                                           ).copyWith(
//                                                             fontWeight:
//                                                                 FontWeight.bold,
//                                                           ),
//                                                     ),
//                                                     Text(
//                                                       textDirection:
//                                                           TextDirection.rtl,

//                                                       transportOptions[localSelectedIndex]["kl"],
//                                                       style:
//                                                           StyleTextManager.textStyle18w400Gray(
//                                                             context,
//                                                           ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ],
//                                             ),
//                                             const SizedBox(height: 16),

//                                             Row(
//                                               children: List.generate(
//                                                 transportOptions.length,

//                                                 (index) {
//                                                   return Expanded(
//                                                     child: TransportOption(
//                                                       title:
//                                                           transportOptions[index]["title"],
//                                                       subtitle:
//                                                           transportOptions[index]["subtitle"],
//                                                       iconPath:
//                                                           transportOptions[index]["icon"],
//                                                       isSelected:
//                                                           localSelectedIndex ==
//                                                           index,
//                                                       onTap: () {
//                                                         setModalState(() {
//                                                           localSelectedIndex =
//                                                               index;
//                                                         });
//                                                       },
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),

//                                             ButtonAlignCustom(
//                                               text: TextManager.textContinue,
//                                               bottomPadding: 0.0.h,
//                                               TopPadding: 0.03.h,
//                                               onPressed: () {
//                                                 // Navigator.push(
//                                                 //   context,
//                                                 //   MaterialPageRoute(
//                                                 //     builder: (context) =>
//                                                 //         HomeBottomNavBar(),
//                                                 //   ),
//                                                 // );
//                                               },
//                                             ),
//                                           ],
//                                         ),
//                                       );
//                                     },
//                                   );
//                                 },
//                               );
//                             },
//                           ),
//                           IconButton(
//                             icon: CircleAvatar(
//                               child: SvgPicture.asset(
//                                 ImageManager.lo,
//                                 height: 30.h,
//                                 color: ColorManager.colorButton,
//                               ),
//                               radius: 30.r,
//                               backgroundColor: ColorManager.colorWhite,
//                             ),
//                             onPressed: () async {
//                               bool hasPermission =
//                                   await _handleLocationPermission();
//                               if (!hasPermission) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(
//                                     content: Text("من فضلك فعّل إذن الموقع"),
//                                   ),
//                                 );
//                                 return;
//                               }

//                               Position position =
//                                   await Geolocator.getCurrentPosition(
//                                     desiredAccuracy: LocationAccuracy.high,
//                                   );

//                               // حرك الكاميرا لموقعك
//                               mapController?.animateCamera(
//                                 CameraUpdate.newCameraPosition(
//                                   CameraPosition(
//                                     target: LatLng(
//                                       position.latitude,
//                                       position.longitude,
//                                     ),
//                                     zoom: 17, // تقريب
//                                   ),
//                                 ),
//                               );

//                               // (اختياري) تحط Marker عند موقعك
//                               setState(() {
//                                 _markers.clear();
//                                 _markers.add(
//                                   Marker(
//                                     markerId: MarkerId("current_location"),
//                                     position: LatLng(
//                                       position.latitude,
//                                       position.longitude,
//                                     ),
//                                   ),
//                                 );
//                               });
//                             },
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 // ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

// /// أنماط التوجيه
// enum RoutingMode { streets, direct, waypoints, auto }

// /// خدمة Google Directions (تُستخدم فقط في وضع الشوارع)
// class DirectionsService {
//   final String apiKey;
//   DirectionsService(this.apiKey);

//   Future<List<LatLng>> getRoutePoints(LatLng origin, LatLng destination) async {
//     final url =
//         'https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&mode=walking&key=$apiKey';

//     final resp = await http.get(Uri.parse(url));
//     if (resp.statusCode != 200) {
//       throw Exception('Directions HTTP error: ${resp.statusCode}');
//     }
//     final data = jsonDecode(resp.body);

//     if (data['routes'] == null || (data['routes'] as List).isEmpty) {
//       // في حالة عدم وجود مسار من جوجل (نادرًا) نرجع خطًا مباشرًا
//       return [origin, destination];
//     }

//     final encoded = data['routes'][0]['overview_polyline']['points'];
//     return _decodePolyline(encoded);
//   }

//   List<LatLng> _decodePolyline(String encoded) {
//     List<LatLng> poly = [];
//     int index = 0, len = encoded.length;
//     int lat = 0, lng = 0;

//     while (index < len) {
//       int b, shift = 0, result = 0;
//       do {
//         b = encoded.codeUnitAt(index++) - 63;
//         result |= (b & 0x1F) << shift;
//         shift += 5;
//       } while (b >= 0x20);
//       int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
//       lat += dlat;

//       shift = 0;
//       result = 0;
//       do {
//         b = encoded.codeUnitAt(index++) - 63;
//         result |= (b & 0x1F) << shift;
//         shift += 5;
//       } while (b >= 0x20);
//       int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
//       lng += dlng;

//       poly.add(LatLng(lat / 1E5, lng / 1E5));
//     }
//     return poly;
//   }
// }

// /// الكنترولر المسؤول عن اختيار النمط وبناء الـ Polyline
// class LiveRoutingController extends ChangeNotifier {
//   final DirectionsService directions;

//   RoutingMode mode;
//   LatLng? myLoc;
//   LatLng? targetLoc;

//   /// نقاط مخصّصة لمسار داخل الصحن (اختياري)
//   List<LatLng> manualWaypoints;

//   /// مضلع تقريبي لحدود صحن الحرم (بدّل النقاط بما يناسبك)
//   final List<LatLng> haramPolygon;

//   Set<Polyline> polylines = {};

//   LiveRoutingController({
//     required this.directions,
//     this.mode = RoutingMode.auto,
//     this.manualWaypoints = const [],
//     this.haramPolygon = const [
//       // حدود تقريبية (مثال) — غيّرها حسب الحاجة
//       LatLng(21.423540, 39.825900),
//       LatLng(21.423540, 39.826900),
//       LatLng(21.422300, 39.827200),
//       LatLng(21.421700, 39.826200),
//       LatLng(21.422300, 39.825600),
//     ],
//   });

//   void setMode(RoutingMode m) {
//     mode = m;
//     _updateRoute();
//   }

//   void setWaypoints(List<LatLng> wps) {
//     manualWaypoints = wps;
//     _updateRoute();
//   }

//   void updateMyLocation(LatLng loc) {
//     myLoc = loc;
//     _updateRoute();
//   }

//   void updateTargetLocation(LatLng loc) {
//     targetLoc = loc;
//     _updateRoute();
//   }

//   Future<void> _updateRoute() async {
//     if (myLoc == null || targetLoc == null) return;

//     List<LatLng> points;

//     final bothInsideHaram = _bothInside(haramPolygon, myLoc!, targetLoc!);

//     final useDirect =
//         mode == RoutingMode.direct ||
//         (mode == RoutingMode.auto &&
//             bothInsideHaram &&
//             manualWaypoints.isEmpty);

//     final useWaypoints =
//         mode == RoutingMode.waypoints ||
//         (mode == RoutingMode.auto &&
//             bothInsideHaram &&
//             manualWaypoints.isNotEmpty);

//     try {
//       if (useWaypoints) {
//         // أنا → waypoints → الهدف (مع تكسير بسيط للسجمنتس عشان الشكل يبقى ناعم)
//         points = [myLoc!, ...manualWaypoints, targetLoc!];
//         points = _densify(points, samplesPerSegment: 10);
//       } else if (useDirect) {
//         // خط مباشر داخل الصحن
//         points = _straightLine(myLoc!, targetLoc!, samples: 40);
//       } else {
//         // شوارع من جوجل
//         points = await directions.getRoutePoints(myLoc!, targetLoc!);
//       }
//     } catch (_) {
//       // في حال فشل طلب Directions لأي سبب → fallback خط مباشر
//       points = _straightLine(myLoc!, targetLoc!, samples: 40);
//     }

//     polylines = {
//       Polyline(
//         polylineId: const PolylineId('route'),
//         points: points,
//         width: 6,
//         color: const Color(0xFF1565C0),
//       ),
//     };
//     notifyListeners();
//   }

//   // ===== Helpers =====

//   bool _bothInside(List<LatLng> polygon, LatLng a, LatLng b) {
//     if (polygon.length < 3) return false;
//     return _pointInPolygon(a, polygon) && _pointInPolygon(b, polygon);
//   }

//   /// Ray casting
//   bool _pointInPolygon(LatLng p, List<LatLng> poly) {
//     bool inside = false;
//     for (int i = 0, j = poly.length - 1; i < poly.length; j = i++) {
//       final xi = poly[i].longitude, yi = poly[i].latitude;
//       final xj = poly[j].longitude, yj = poly[j].latitude;
//       final intersect =
//           ((yi > p.latitude) != (yj > p.latitude)) &&
//           (p.longitude <
//               (xj - xi) *
//                       (p.latitude - yi) /
//                       ((yj - yi) == 0 ? 1e-12 : (yj - yi)) +
//                   xi);
//       if (intersect) inside = !inside;
//     }
//     return inside;
//   }

//   /// خط مستقيم مكسّم لنقاط عديدة (ناعم أكتر من نقطتين فقط)
//   List<LatLng> _straightLine(LatLng a, LatLng b, {int samples = 32}) {
//     final pts = <LatLng>[];
//     for (int i = 0; i <= samples; i++) {
//       final t = i / samples;
//       final lat = a.latitude + (b.latitude - a.latitude) * t;
//       final lng = a.longitude + (b.longitude - a.longitude) * t;
//       pts.add(LatLng(lat, lng));
//     }
//     return pts;
//   }

//   /// يكسّر كل Segment بين نقطتين لعدّة نقاط (يحسن شكل المسار المخصّص)
//   List<LatLng> _densify(List<LatLng> base, {int samplesPerSegment = 8}) {
//     if (base.length < 2) return base;
//     final out = <LatLng>[];
//     for (int k = 0; k < base.length - 1; k++) {
//       out.addAll(
//         _straightLine(base[k], base[k + 1], samples: samplesPerSegment),
//       );
//     }
//     out.add(base.last);
//     return out;
//   }
// }

// ززززززززززززززززززززززززززززززززززززززززززز

// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';

// class DistancePage extends StatefulWidget {
//   const DistancePage({super.key});

//   @override
//   State<DistancePage> createState() => _DistancePageState();
// }

// class _DistancePageState extends State<DistancePage> {
//   String distanceText = "لم يتم الحساب بعد";

//   // مثال لإحداثيات الشخص التاني (غيرها على حسب مكانه)
//   final double otherLat = 30.0444;  // القاهرة
//   final double otherLng = 31.2357;

//   Future<void> calculateDistance() async {
//     // 1. نتأكد من الأذونات
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       setState(() {
//         distanceText = "خدمة تحديد الموقع غير مفعلة";
//       });
//       return;
//     }

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         setState(() {
//           distanceText = "تم رفض إذن الموقع";
//         });
//         return;
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       setState(() {
//         distanceText = "إذن الموقع مرفوض نهائيًا";
//       });
//       return;
//     }

//     // 2. الحصول على موقعي الحالي
//     Position myPosition = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     // 3. حساب المسافة
//     double distanceInMeters = Geolocator.distanceBetween(
//       myPosition.latitude,
//       myPosition.longitude,
//       otherLat,
//       otherLng,
//     );

//     double distanceInKm = distanceInMeters / 1000;

//     setState(() {
//       distanceText =
//           "المسافة بينك وبين الشخص التاني: \n${distanceInKm.toStringAsFixed(2)} كم";
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("حساب المسافة"),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               distanceText,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 20),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: calculateDistance,
//               child: const Text("احسب المسافة"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// الكود ده صح بيتشغل علي تحديد موقعي والنقطه لجايه من الشخص التاني

// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class DistanceMapPage extends StatefulWidget {
//   const DistanceMapPage({super.key});

//   @override
//   State<DistanceMapPage> createState() => _DistanceMapPageState();
// }

// class _DistanceMapPageState extends State<DistanceMapPage> {
//   GoogleMapController? mapController;
//   LatLng? myLocation;
//   LatLng otherLocation = const LatLng(
//     30.612105303255692,
//     31.740454365624473,
//   );
//   String distanceText = "اضغط على الزر لحساب المسافة";
//   Set<Marker> markers = {};
//   Set<Polyline> polylines = {};

//   @override
//   void initState() {
//     super.initState();
//     _determinePosition();
//   }

//   Future<void> _determinePosition() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) return;

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) return;
//     }

//     if (permission == LocationPermission.deniedForever) return;

//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     setState(() {
//       myLocation = LatLng(position.latitude, position.longitude);

//       markers = {
//         Marker(markerId: const MarkerId("me"), position: myLocation!),
//         Marker(markerId: const MarkerId("other"), position: otherLocation),
//       };
//     });
//   }

//   void _calculateDistance() {
//     if (myLocation == null) return;

//     double distanceInMeters = Geolocator.distanceBetween(
//       myLocation!.latitude,
//       myLocation!.longitude,
//       otherLocation.latitude,
//       otherLocation.longitude,
//     );

//     double distanceInKm = distanceInMeters;

//     setState(() {
//       distanceText = "المسافة: ${distanceInKm.toStringAsFixed(2)} متر";

//       polylines = {
//         Polyline(
//           polylineId: const PolylineId("line"),
//           points: [myLocation!, otherLocation],
//           color: Colors.blue,
//           width: 5,
//         ),
//       };
//     });

//     mapController?.animateCamera(
//       CameraUpdate.newLatLngBounds(
//         LatLngBounds(
//           southwest: LatLng(
//             myLocation!.latitude <= otherLocation.latitude
//                 ? myLocation!.latitude
//                 : otherLocation.latitude,
//             myLocation!.longitude <= otherLocation.longitude
//                 ? myLocation!.longitude
//                 : otherLocation.longitude,
//           ),
//           northeast: LatLng(
//             myLocation!.latitude >= otherLocation.latitude
//                 ? myLocation!.latitude
//                 : otherLocation.latitude,
//             myLocation!.longitude >= otherLocation.longitude
//                 ? myLocation!.longitude
//                 : otherLocation.longitude,
//           ),
//         ),
//         50,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("المسافة على الخريطة")),
//       body: Column(
//         children: [
//           Expanded(
//             child: myLocation == null
//                 ? const Center(child: CircularProgressIndicator())
//                 : GoogleMap(
//                     onMapCreated: (controller) => mapController = controller,
//                     initialCameraPosition: CameraPosition(
//                       target: myLocation!,

//                       zoom: 14,
//                     ),
//                     mapType: MapType.satellite,
//                     markers: markers,
//                     polylines: polylines,
//                   ),
//           ),
//           Container(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 Text(
//                   distanceText,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 ElevatedButton(
//                   onPressed: _calculateDistance,
//                   child: const Text("احسب المسافة وارسم الخط"),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// الي هنا

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:math' as math;

class DistanceMapPage extends StatefulWidget {
  const DistanceMapPage({super.key});

  @override
  State<DistanceMapPage> createState() => _DistanceMapPageState();
}

class _DistanceMapPageState extends State<DistanceMapPage> {
  GoogleMapController? mapController;

  LatLng myLocation = const LatLng(21.42243460950722, 39.82611209386735);
  LatLng? otherLocation;

  final LatLngBounds haramBounds = LatLngBounds(
    southwest: LatLng(21.4215, 39.8250), // جنوب غرب
    northeast: LatLng(21.4235, 39.8275), // شمال شرق
  );

  String distanceText = TextManager.setLocation;

  String distanceTimeW = TextManager.setLocation;

  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  // 🟢 حساب بسيط للمشي (خط مستقيم)
  void calculateWalking() {
    if (otherLocation == null) return;

    double distanceInMeters = Geolocator.distanceBetween(
      myLocation.latitude,
      myLocation.longitude,
      otherLocation!.latitude,
      otherLocation!.longitude,
    );

    double distanceInKm = distanceInMeters / 1000;
    double speedWalk = 5; // كم/ساعة
    double timeInHours = distanceInKm / speedWalk;

    setState(() {
      distanceText =
          "${distanceInMeters.toStringAsFixed(0)} ${TextManager.meter}";
      distanceTimeW = "${_formatDuration(timeInHours)} ${TextManager.walk}";

      polylines = {
        Polyline(
          polylineId: const PolylineId("walk"),
          points: [myLocation, otherLocation!],
          color: Colors.green,
          width: 3,
        ),
      };
    });
  }

  // صياغة الزمن
  String _formatDuration(double timeInHours) {
    int totalMinutes = (timeInHours * 60).round();
    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    if (hours > 0 && minutes > 0) {
      return "$hours ساعة و $minutes دقيقة";
    } else if (hours > 0) {
      return "$hours ${TextManager.hour}";
    } else if (minutes == 0) {
      return "${TextManager.lessThanMinute}";
    } else {
      return "$minutes ${TextManager.minutes}";
    }
  }

  final LatLng kaabaCenter = LatLng(21.422487, 39.826206);
  // late final LatLngBounds haramBounds;

  @override
  void initState() {
    super.initState();
    markers = {Marker(markerId: const MarkerId("me"), position: myLocation)};

    final double bufferKm = 0.6;
    final double degreeOffset = bufferKm / 333.0;

    // haramBounds = LatLngBounds(
    //   southwest: LatLng(
    //     kaabaCenter.latitude - degreeOffset,
    //     kaabaCenter.longitude - degreeOffset,
    //   ),
    // northeast: LatLng(
    //   kaabaCenter.latitude + degreeOffset,
    //   kaabaCenter.longitude + degreeOffset,
    // ),
    // );
  }

  void _setOtherLocation(LatLng position) async {
    setState(() {
      otherLocation = position;
      markers = {
        Marker(markerId: const MarkerId("me"), position: myLocation),
        Marker(markerId: const MarkerId("other"), position: otherLocation!),
      };
    });
    calculateWalking(); // 🟢 حساب المسافة
    if (otherLocation == null || mapController == null) return;

    final southwest = LatLng(
      math.min(myLocation.latitude, otherLocation!.latitude),
      math.min(myLocation.longitude, otherLocation!.longitude),
    );
    final northeast = LatLng(
      math.max(myLocation.latitude, otherLocation!.latitude),
      math.max(myLocation.longitude, otherLocation!.longitude),
    );

    final bounds = LatLngBounds(southwest: southwest, northeast: northeast);

    try {
      await mapController?.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 60),
      );
    } catch (e) {
      // فشل تعيين الـ bounds — نعمل fallback بمركز وزووم مناسب
      await mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(
            (myLocation.latitude + otherLocation!.latitude) / 2,
            (myLocation.longitude + otherLocation!.longitude) / 2,
          ),
          17,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            GoogleMap(
              onMapCreated: (controller) => mapController = controller,
              initialCameraPosition: CameraPosition(
                target: kaabaCenter,
                zoom: 18,
              ),
              cameraTargetBounds: CameraTargetBounds(
                haramBounds,
              ), // 🔒 الحرم بس
              minMaxZoomPreference: const MinMaxZoomPreference(17, 20),
              zoomControlsEnabled: false,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              mapType: MapType.hybrid,
              markers: markers,
              polylines: polylines,
              onTap: _setOtherLocation,
            ),

            // زرار يفتح البوتوم شيت
            Positioned(
              bottom: 10,
              left: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Positioned(
                    bottom: 40,
                    left: 20,
                    right: 20,
                    child: IconButton(
                      icon: CircleAvatar(
                        child: SvgPicture.asset(
                          ImageManager.locationIcon,
                          height: 28.h,
                        ),
                        radius: 30.r,
                        backgroundColor: ColorManager.colorWhite,
                      ),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () => Navigator.pop(context),
                                        icon: const Icon(Icons.close),
                                      ),
                                      const Spacer(),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            distanceTimeW,
                                            style:
                                                StyleTextManager.textStyle20w500Black1(
                                                  context,
                                                ).copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                            textDirection: TextDirection.rtl,
                                          ),
                                          Text(
                                            distanceText,

                                            style:
                                                StyleTextManager.textStyle18w400Gray(
                                                  context,
                                                ),
                                            textDirection: TextDirection.rtl,
                                          ),
                                          SvgPicture.asset(
                                            ImageManager.walks,
                                            color: ColorManager.colorButton,
                                            height: 30.h,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  ButtonAlignCustom(
                                    text: TextManager.textContinue,
                                    bottomPadding: 0.0.h,
                                    TopPadding: 0.03.h,
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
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
