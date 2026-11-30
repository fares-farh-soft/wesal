import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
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
import 'package:wesal_app/view/hotels/hotel_Info_card/hotel_Info_card.dart';
import 'package:http/http.dart' as http;

class HotelDetailsPage extends StatefulWidget {
  HotelDetailsPage({super.key});

  @override
  State<HotelDetailsPage> createState() => _HotelDetailsPageState();
}

class _HotelDetailsPageState extends State<HotelDetailsPage> {
  GoogleMapController? mapController;

  /// موقعك (للتجربة ثابت مؤقتًا)
  LatLng myLocation = const LatLng(21.42241551769377, 39.826168675271916);

  /// موقع الفندق (ثابت)
  final LatLng hotelLocation = const LatLng(21.418752509728154, 39.826196);

  LatLng? otherLocation;

  String distanceText = "حدد الموقع";
  String distanceTextTow = "حدد الموقع";
  String distanceTimeCar = "حدد الموقع";
  String distanceTimeW = "حدد الموقع";

  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  // 🚗 حساب المسار بالعربية (Google Directions API)
  Future<void> getRouteAndTime() async {
    if (otherLocation == null) return;
    try {
      final apiKey = "AIzaSyD5t_xWoCnG3TAAjcKoGHxLbTNCfXmfguY";
      final url = Uri.parse(
        "https://maps.googleapis.com/maps/api/directions/json?"
        "origin=${myLocation.latitude},${myLocation.longitude}"
        "&destination=${otherLocation!.latitude},${otherLocation!.longitude}"
        "&mode=driving"
        "&alternatives=false"
        "&key=$apiKey",
      );

      final response = await http.get(url);
      if (response.statusCode != 200) return;

      final data = jsonDecode(response.body);
      if (data["status"] != "OK" || (data["routes"] as List).isEmpty) return;

      final route = data["routes"][0];
      final List legs = route["legs"] as List;

      int totalDistanceMeters = 0;
      int totalDurationSeconds = 0;

      for (final dynamic l in legs) {
        final Map leg = l as Map;
        totalDistanceMeters += (leg["distance"]?["value"] ?? 0) as int;
        totalDurationSeconds +=
            ((leg["duration_in_traffic"]?["value"]) ??
                    (leg["duration"]?["value"]) ??
                    0)
                as int;
      }

      // فك الـ polyline
      final String encodedPoints = route["overview_polyline"]["points"];
      final List<PointLatLng> decoded = decodePolyline(encodedPoints);
      final List<LatLng> polylineCoords = decoded
          .map((p) => LatLng(p.latitude, p.longitude))
          .toList();

      LatLngBounds bounds = _boundsFromLatLngList(polylineCoords);

      // الزمن بصيغة مفهومة
      final double timeInHours = totalDurationSeconds / 3600.0;
      final String formattedTime = _formatDuration(timeInHours);

      setState(() {
        distanceTextTow =
            "${(totalDistanceMeters / 1000).toStringAsFixed(2)} كم";
        distanceTimeCar = "$formattedTime بالسيارة";

        markers = {
          Marker(markerId: const MarkerId("me"), position: myLocation),
          Marker(markerId: const MarkerId("hotel"), position: hotelLocation),
        };

        polylines = {
          Polyline(
            polylineId: const PolylineId("route"),
            points: polylineCoords,
            color: Colors.blue,
            width: 5,
          ),
        };
      });

      await mapController?.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 60),
      );
    } catch (e) {
      print("getRouteAndTime error: $e");
    }
  }

  // حدود المسار
  LatLngBounds _boundsFromLatLngList(List<LatLng> list) {
    double south = list.first.latitude;
    double north = list.first.latitude;
    double west = list.first.longitude;
    double east = list.first.longitude;

    for (final p in list) {
      if (p.latitude < south) south = p.latitude;
      if (p.latitude > north) north = p.latitude;
      if (p.longitude < west) west = p.longitude;
      if (p.longitude > east) east = p.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(south, west),
      northeast: LatLng(north, east),
    );
  }

  // فك polyline
  List<PointLatLng> decodePolyline(String polyline) {
    List<PointLatLng> points = [];
    int index = 0, len = polyline.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = polyline.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = polyline.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      points.add(PointLatLng(lat / 1E5, lng / 1E5));
    }
    return points;
  }

  // صياغة الزمن
  String _formatDuration(double timeInHours) {
    int totalMinutes = (timeInHours * 60).round();
    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    if (hours > 0 && minutes > 0) {
      return "$hours ساعة و $minutes دقيقة";
    } else if (hours > 0) {
      return "$hours ساعة";
    } else if (minutes == 0) {
      return "اقل من دقيقة";
    } else {
      return "$minutes دقيقة";
    }
  }

  final LatLng kaabaCenter = LatLng(21.419384762096534, 39.82556764229316);
  late final LatLngBounds haramBounds;

  @override
  void initState() {
    super.initState();

    final double bufferKm = 0.6;
    final double degreeOffset = bufferKm / 111.0;

    haramBounds = LatLngBounds(
      southwest: LatLng(
        kaabaCenter.latitude - degreeOffset,
        kaabaCenter.longitude - degreeOffset,
      ),
      northeast: LatLng(
        kaabaCenter.latitude + degreeOffset,
        kaabaCenter.longitude + degreeOffset,
      ),
    );

    markers = {
      Marker(markerId: const MarkerId("me"), position: myLocation),
      Marker(markerId: const MarkerId("hotel"), position: hotelLocation),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ColorManager.backgroundColorWhite,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(top: 10, left: 16, right: 16, bottom: 10).w.h,
        decoration: BoxDecoration(
          color: ColorManager.colorDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 80.h, // ⬅️ ارتفاع ثابت متجاوب
            child: Column(
              mainAxisSize: MainAxisSize.min, // مهم

              children: [
                Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    Text(
                      TextManager.thePrice,
                      style: StyleTextManager.textStyle22w400White,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 40.h,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HotelInfoCard(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: ColorManager.colorButton,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),

                          child: FittedBox(
                            // ⬅️ علشان النص ما يكسرش
                            child: Text(
                              TextManager.book,
                              style: StyleTextManager.textStyle16w400Gray(
                                context,
                              ).copyWith(color: ColorManager.colorWhite),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      // ⬅️ خليه كمان مرن
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'ريال / ليلة ',
                            style: StyleTextManager.textStyle25w500White,
                          ),
                          Text(
                            '900',
                            style: StyleTextManager.textStyle25w500White,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  ImageManager.rectangle3,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 42.h,
                  left: 16.w,
                  child: CircleAvatar(
                    radius: 23.r,
                    backgroundColor: Colors.black.withOpacity(0.25),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        ImageManager.backIcon,
                        height: 24.h,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 42.h,
                  right: 16.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3), // الخلفية الشفافة
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star,
                          size: 20.sp,
                          color: ColorManager.colorStarYellow,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          "3.7",
                          style: StyleTextManager.textStyle22w400White,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Transform.translate(
                    offset: Offset(0, -10.h),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.colorDetails,
                        borderRadius: BorderRadius.circular(
                          16,
                          // top: Radius.circular(24.r),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,

                        children: [
                          Row(
                            textDirection:
                                Localizations.localeOf(context).languageCode ==
                                    'en'
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            children: [
                              IconButton(
                                icon: SvgPicture.asset(
                                  ImageManager.saveIcon2,
                                  height: 24.h,
                                ),
                                onPressed: () {},
                              ),
                              // Spacer(),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  textDirection:
                                      Localizations.localeOf(
                                            context,
                                          ).languageCode ==
                                          'en'
                                      ? TextDirection.rtl
                                      : TextDirection.ltr,
                                  children: [
                                    Text(
                                      maxLines: 3,
                                      TextManager.hotelFairmont,

                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18.sp,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      textDirection:
                                          Localizations.localeOf(
                                                context,
                                              ).languageCode ==
                                              'en'
                                          ? TextDirection.rtl
                                          : TextDirection.ltr,
                                      children: [
                                        Text(
                                          maxLines: 2,
                                          TextManager.nearHaram,

                                          style: TextStyle(color: Colors.grey),
                                        ),
                                        const SizedBox(width: 8),
                                        SvgPicture.asset(
                                          ImageManager.mapIcon,
                                          height: 24.h,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    textDirection:
                        Localizations.localeOf(context).languageCode == 'en'
                        ? TextDirection.rtl
                        : TextDirection.ltr,
                    children: [
                      Text(
                        TextManager.description,

                        style: StyleTextManager.textStyle24w500(context),
                      ),

                      SizedBox(height: 12.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _InfoBox(icon: ImageManager.elements4, label: "3"),
                          _InfoBox(icon: ImageManager.elements3, label: "3"),
                          _InfoBox(icon: ImageManager.elements2, label: "5"),
                          _InfoBox(icon: ImageManager.elements1, label: "3"),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        TextManager.fairmontDescription,
                        style: StyleTextManager.textStyle18w400Gray(context),
                        // textDirection: TextDirection.rtl,
                        textDirection:
                            Localizations.localeOf(context).languageCode == 'ar'
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        TextManager.hotelAddress,
                        style: StyleTextManager.textStyle24w500(context),
                      ),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 10, left: 16, right: 16),
                      height: 300.h,
                      width: double.infinity,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: GoogleMap(
                          onMapCreated: (controller) =>
                              mapController = controller,
                          initialCameraPosition: CameraPosition(
                            target: kaabaCenter,
                            zoom: 17,
                          ),
                          cameraTargetBounds: CameraTargetBounds(haramBounds),
                          myLocationEnabled: true,
                          zoomControlsEnabled: false,
                          myLocationButtonEnabled: false,
                          mapType: MapType.hybrid,
                          markers: markers,
                          polylines: polylines,
                          gestureRecognizers: {
                            Factory<PanGestureRecognizer>(
                              () => PanGestureRecognizer(),
                            ),
                            Factory<VerticalDragGestureRecognizer>(
                              () => VerticalDragGestureRecognizer(),
                            ),
                            Factory<HorizontalDragGestureRecognizer>(
                              () => HorizontalDragGestureRecognizer(),
                            ),
                            Factory<ScaleGestureRecognizer>(
                              () => ScaleGestureRecognizer(),
                            ),
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      left: 16,
                      right: 16,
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
                                    int localSelectedIndex = 0;

                                    final List<Map<String, dynamic>>
                                    transportOptions = [
                                      {
                                        "title": "",
                                        "subtitle": distanceTimeCar,

                                        "kl": distanceTextTow,

                                        "icon": ImageManager.car,
                                      },
                                    ];

                                    return StatefulBuilder(
                                      builder: (context, setModalState) {
                                        return Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () =>
                                                        Navigator.pop(context),
                                                    icon: const Icon(
                                                      Icons.close,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        transportOptions[localSelectedIndex]["subtitle"],
                                                        style:
                                                            StyleTextManager.textStyle20w500Black1(
                                                              context,
                                                            ).copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                        textDirection:
                                                            TextDirection.rtl,
                                                      ),
                                                      Text(
                                                        transportOptions[localSelectedIndex]["kl"],
                                                        style:
                                                            StyleTextManager.textStyle18w400Gray(
                                                              context,
                                                            ),
                                                        textDirection:
                                                            TextDirection.rtl,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 16),
                                              Row(
                                                children: List.generate(
                                                  transportOptions.length,
                                                  (index) {
                                                    return Expanded(
                                                      child: TransportOption(
                                                        title:
                                                            transportOptions[index]["title"],
                                                        subtitle:
                                                            transportOptions[index]["subtitle"],
                                                        iconPath:
                                                            transportOptions[index]["icon"],
                                                        isSelected:
                                                            localSelectedIndex ==
                                                            index,
                                                        onTap: () async {
                                                          setState(() {
                                                            otherLocation =
                                                                hotelLocation; // ✅ الفندق ثابت
                                                          });
                                                          await getRouteAndTime();
                                                        },
                                                        //  () async {
                                                        //   await getRouteAndTime(); // ✅ بس العربية
                                                        //   setModalState(() {
                                                        //     localSelectedIndex =
                                                        //         index;
                                                        //   });
                                                        // },
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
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
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
//             ),
//           ],
//         ),
//       ],
//     ),
//   ),
// );

class _InfoBox extends StatelessWidget {
  final String icon;
  final String label;

  const _InfoBox({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 100.w,
      padding: EdgeInsets.only(
        left: MediaQuery.of(context).size.width * 0.01.w,
        right: MediaQuery.of(context).size.width * 0.01.w,
      ),

      decoration: BoxDecoration(
        color: ColorManager.colorDetails,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              height: 30.h,
              color: ColorManager.colorButton,
            ),

            SizedBox(width: 12.h),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildRoomImage(String path, {String? overlayText}) {
  return Container(
    width: 75.w,
    height: 75.h,
    padding: EdgeInsets.all(2),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        children: [
          Image.asset(path, width: 75.w, height: 75.h, fit: BoxFit.cover),
          if (overlayText != null)
            Container(
              width: 90.w,
              height: 90.h,
              color: Colors.black.withOpacity(0.4),
              alignment: Alignment.center,
              child: Text(
                overlayText,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
