// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:flutter_polyline_points/flutter_polyline_points.dart';
// import 'package:http/http.dart' as http;
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// // // class DirectionsHelper {
// // //   static const String apiKey =
// // //       "AIzaSyDaImFKma2Xpl87lnn-2-xZycVttsWcy8U"; // حط مفتاح Google Directions API هنا

// // //   static Future<Set<Polyline>> getRoutePolyline(
// // //     LatLng start,
// // //     LatLng end,
// // //   ) async {
// // //     final url = Uri.parse(
// // //       "https://maps.googleapis.com/maps/api/directions/json?"
// // //       "origin=${start.latitude},${start.longitude}"
// // //       "&destination=${end.latitude},${end.longitude}"
// // //       "&mode=walking"
// // //       "&key=$apiKey",
// // //     );

// // //     final response = await http.get(url);
// // //     final data = json.decode(response.body);

// // //     if (data['routes'].isEmpty) return {};

// // //     // فك المسار
// // //     final points = PolylinePoints.decodePolyline(
// // //       data['routes'][0]['overview_polyline']['points'],
// // //     );

// // //     List<LatLng> polylineCoords = [];
// // //     for (var point in points) {
// // //       polylineCoords.add(LatLng(point.latitude, point.longitude));
// // //     }

// // //     return {
// // //       Polyline(
// // //         polylineId: const PolylineId("walking_route"),
// // //         points: polylineCoords,
// // //         color: Colors.blue,
// // //         width: 5,
// // //         patterns: [PatternItem.dash(20), PatternItem.gap(10)], // خط متقطع
// // //       ),
// // //     };
// // //   }
// // // }

// // import 'dart:convert';
// // import 'package:google_maps_flutter/google_maps_flutter.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:flutter_polyline_points/flutter_polyline_points.dart';

// // class DirectionsService {
// //   final String apiKey;
// //   DirectionsService(this.apiKey);

// //   Future<List<LatLng>> getRoutePoints(LatLng origin, LatLng destination) async {
// //     final url =
// //         'https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&mode=walking&key=$apiKey';

// //     final response = await http.get(Uri.parse(url));
// //     final data = jsonDecode(response.body);

// //     final encodedPoints = data['routes'][0]['overview_polyline']['points'];
// //     return _decodePolyline(encodedPoints);
// //   }

// //   List<LatLng> _decodePolyline(String encoded) {
// //     List<LatLng> poly = [];
// //     int index = 0, len = encoded.length;
// //     int lat = 0, lng = 0;

// //     while (index < len) {
// //       int b, shift = 0, result = 0;
// //       do {
// //         b = encoded.codeUnitAt(index++) - 63;
// //         result |= (b & 0x1F) << shift;
// //         shift += 5;
// //       } while (b >= 0x20);
// //       int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
// //       lat += dlat;

// //       shift = 0;
// //       result = 0;
// //       do {
// //         b = encoded.codeUnitAt(index++) - 63;
// //         result |= (b & 0x1F) << shift;
// //         shift += 5;
// //       } while (b >= 0x20);
// //       int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
// //       lng += dlng;

// //       poly.add(LatLng(lat / 1E5, lng / 1E5));
// //     }
// //     return poly;
// //   }
// // }

// // class LiveRoutingController extends ChangeNotifier {
// //   final DirectionsService directions;
// //   LatLng? myLoc;
// //   LatLng? targetLoc;
// //   Set<Polyline> polylines = {};

// //   LiveRoutingController({required this.directions});

// //   void updateMyLocation(LatLng loc) {
// //     myLoc = loc;
// //     _updateRoute();
// //   }

// //   void updateTargetLocation(LatLng loc) {
// //     targetLoc = loc;
// //     _updateRoute();
// //   }

// //   Future<void> _updateRoute() async {
// //     if (myLoc == null || targetLoc == null) return;

// //     final points = await directions.getRoutePoints(myLoc!, targetLoc!);
// //     polylines = {
// //       Polyline(
// //         polylineId: PolylineId('route'),
// //         points: points,
// //         color: Colors.blue,
// //         width: 5,
// //       ),
// //     };
// //     notifyListeners();
// //   }
// // }

// // class Mapg extends StatefulWidget {
// //   const Mapg({super.key});
// //   @override
// //   State<Mapg> createState() => _MapgState();
// // }

// // class _MapgState extends State<Mapg> {
// //   late final LiveRoutingController ctrl;

// //   // مثال بداية
// //   final LatLng myStart = const LatLng(21.422487, 39.826206);
// //   final LatLng friendStart = const LatLng(21.423800, 39.827900);

// //   @override
// //   @override
// // void initState() {
// //   super.initState();

 

// //   WidgetsBinding.instance.addPostFrameCallback((_) {
// //     ctrl.updateMyLocation(myStart);
// //     ctrl.updateTargetLocation(friendStart);
// //   });
// // }
// //   @override
// //   Widget build(BuildContext context) {
// //     return AnimatedBuilder(
// //       animation: ctrl,
// //       builder: (_, __) {
// //         final my = ctrl.myLoc ?? myStart;
// //         return Scaffold(
// //           body: GoogleMap(
// //             initialCameraPosition: CameraPosition(target: my, zoom: 17),
// //             mapType: MapType.hybrid, // قمر صناعي + أسماء
// //             polylines: ctrl.polylines,
// //             markers: {
// //               if (ctrl.myLoc != null)
// //                 Marker(markerId: const MarkerId('me'), position: ctrl.myLoc!),
// //               if (ctrl.targetLoc != null)
// //                 Marker(
// //                   markerId: const MarkerId('friend'),
// //                   position: ctrl.targetLoc!,
// //                 ),
// //             },
// //             myLocationEnabled: true,
// //             myLocationButtonEnabled: true,
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }

// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:http/http.dart' as http;

// enum RoutingMode { streets, direct, waypoints, auto }

// class DirectionsService {
//   final String apiKey;
//   DirectionsService(this.apiKey);

//   Future<List<LatLng>> getRoutePoints(
//       LatLng origin, LatLng destination) async {
//     final url =
//         'https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&mode=walking&key=$apiKey';

//     final resp = await http.get(Uri.parse(url));
//     if (resp.statusCode != 200) {
//       throw Exception('Directions HTTP error: ${resp.statusCode}');
//     }
//     final data = jsonDecode(resp.body);

//     if (data['routes'] == null || (data['routes'] as List).isEmpty) {
//       // مفيش مسار راجع من جوجل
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

// class LiveRoutingController extends ChangeNotifier {
//   final DirectionsService directions;

//   RoutingMode mode;
//   LatLng? myLoc;
//   LatLng? targetLoc;

//   /// لو عايز تمر بمسار معيّن داخل الصحن (اختياري)
//   List<LatLng> manualWaypoints;

//   /// المضلع التقريبي لحدود صحن الحرم (املأه بإحداثيات مناسبة)
//   final List<LatLng> haramPolygon;

//   Set<Polyline> polylines = {};

//   LiveRoutingController({
//     required this.directions,
//     this.mode = RoutingMode.auto,
//     this.manualWaypoints = const [],
//     this.haramPolygon = const [
//       // أمثلة تقريبية — بدّلها بما يناسبك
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

//     final useDirect = mode == RoutingMode.direct ||
//         (mode == RoutingMode.auto && bothInsideHaram && manualWaypoints.isEmpty);

//     final useWaypoints = mode == RoutingMode.waypoints ||
//         (mode == RoutingMode.auto && bothInsideHaram && manualWaypoints.isNotEmpty);

//     try {
//       if (useWaypoints) {
//         // ابني المسار: أنا → الويبوينتس → الهدف
//         points = [myLoc!, ...manualWaypoints, targetLoc!];
//         points = _densify(points, samplesPerSegment: 10); // سموث بسيط
//       } else if (useDirect) {
//         points = _straightLine(myLoc!, targetLoc!, samples: 40);
//       } else {
//         points = await directions.getRoutePoints(myLoc!, targetLoc!);
//       }
//     } catch (_) {
//       // في حالة فشل Directions، ارسم خط مباشر كـ fallback
//       points = _straightLine(myLoc!, targetLoc!, samples: 40);
//     }

//     polylines = {
//       Polyline(
//         polylineId: const PolylineId('route'),
//         points: points,
//         width: 6,
//         color: const Color(0xFF1565C0),
//         patterns: const [], // خليه خط مستمر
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
//       final intersect = ((yi > p.latitude) != (yj > p.latitude)) &&
//           (p.longitude <
//               (xj - xi) * (p.latitude - yi) / ((yj - yi) == 0 ? 1e-12 : (yj - yi)) +
//                   xi);
//       if (intersect) inside = !inside;
//     }
//     return inside;
//   }

//   /// خط مستقيم مكسّم لنِقاط عديدة (شكله أنعم من نقطتين فقط)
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

//   /// يكسّر كل Segment بين نقطتين لعدّة نقاط (يُحسّن شكل المسار المخصّص)
//   List<LatLng> _densify(List<LatLng> base, {int samplesPerSegment = 8}) {
//     if (base.length < 2) return base;
//     final out = <LatLng>[];
//     for (int k = 0; k < base.length - 1; k++) {
//       out.addAll(_straightLine(base[k], base[k + 1], samples: samplesPerSegment));
//     }
//     out.add(base.last);
//     return out;
//   }
// }
