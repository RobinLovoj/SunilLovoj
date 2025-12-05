
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lovoj/app/aap_widgets/google_map/google_map_widget.dart';
import 'package:lovoj/app/aap_widgets/google_map/map_style_json.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/avatar_glow/widget_to_text.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/stylist/mock_data/mock_data.dart';
import 'package:lovoj/stylist/model/stylist_appointment_list_model.dart';
import 'package:lovoj/stylist/persentation/stylist_home_page.dart';

final String destinationMarkerId = 'appointmentLocation';
final String currentMarkerId = 'currentLocation';

final String stylist_rider = 'assets/icon/map_car_marker.png';

class StylistMapWidget extends HookWidget {
  final Appointment item;
  final bool isFullScreen;
  final VoidCallback onFullScreenToggle;
  const StylistMapWidget({
    super.key,
    required this.item,
    this.isFullScreen = false,
    required this.onFullScreenToggle,
  });

  @override
  Widget build(BuildContext context) {
    var marker = useState<Set<Marker>>({});
    var mapController = useMemoized<GoogleMapController?>(() => null);
    var polylines = useState<Set<Polyline>>({});
    var polylinePoints = useMemoized(() => PolylinePoints());
    var currentLocation = useListenable(currentUserLocation);

//  Update Current Location Marker
    Future<void> updateCurrentMarker({LatLng? destination}) async {
      if (item.location == null) return;
      if (currentLocation.value == null) return;
      if (marker.value.isEmpty) return;

      // Decode the stylist_rider image and create a BitmapDescriptor
      BitmapDescriptor? riderIcon;
      try {
        riderIcon = await Image.asset(
          stylist_rider,
        ).toBitmapDescriptor(
          imageSize: Size(80.w, 80.w),
        );
      } catch (e) {
        debugPrint("Error Updating Marker $e");

        riderIcon = BitmapDescriptor.defaultMarker;
      }

      // Remove the old marker
      marker.value.removeWhere((m) => m.markerId == MarkerId(currentMarkerId));

      // Add the new marker
      final newPosition = LatLng(
        currentLocation.value?.latitude ?? 0,
        currentLocation.value?.longitude ?? 0,
      );

      // Calculate rotation angle for the current location marker
      final double rotationAngle = currentLocation.value != null ? currentLocation.value!.heading : 0;

      marker.value.add(Marker(
        markerId: MarkerId(currentMarkerId),
        position: newPosition,
        rotation: rotationAngle,
        icon: riderIcon,
      ));

      if (mapController != null) {
        await mapController!.animateCamera(CameraUpdate.newLatLngZoom(newPosition, 20));
        if (!await mapController!.isMarkerInfoWindowShown(MarkerId(currentMarkerId))) {
          mapController!.showMarkerInfoWindow(MarkerId(currentMarkerId));
        }
      }
    }

// Set Marker
    Future<void> setMarker() async {
      if (item.location == null) return;
      if (currentLocation.value == null) return;

      BitmapDescriptor? locationPin;

      try {
        locationPin = await SizedBox(
          height: 360.h,
          width: 360.w,
          child: Column(
            children: [
              Container(
                width: 240.w,
                height: 240.w,
                decoration: BoxDecoration(
                  color: AppColor.blackGrey,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(Feather.home, color: AppColor.white, size: 120.sp),
                ),
              ),
              Container(
                width: 20.w,
                height: 80.h,
                decoration: BoxDecoration(
                  color: AppColor.blackGrey,
                ),
              )
            ],
          ),
        ).toBitmapDescriptor(
          imageSize: Size(120.w, 120.w),
        );
      } catch (e) {
        locationPin = BitmapDescriptor.defaultMarker;
      }

      BitmapDescriptor? riderIcon;
      try {
        riderIcon = await Image.asset(
          stylist_rider,
        ).toBitmapDescriptor(
          imageSize: Size(80.w, 80.w),
        );
      } catch (e) {
        debugPrint("Error Setting Marker $e");
        riderIcon = BitmapDescriptor.defaultMarker;
      }

      // Calculate rotation angle for the current location marker
      final double rotationAngle = currentLocation.value != null ? currentLocation.value!.heading : 0;

      marker.value = {
        Marker(
          markerId: MarkerId(currentMarkerId),
          position: currentLocation.value != null
              ? LatLng(currentLocation.value?.latitude ?? 0, currentLocation.value?.longitude ?? 0)
              : LatLng(0, 0),
          rotation: rotationAngle,
          icon: riderIcon,
        ),
        Marker(
          markerId: MarkerId(destinationMarkerId),
          position: item.location != null && (item.location!.coordinates?.length ?? 0) > 1
              ? LatLng(item.location!.coordinates![0], item.location!.coordinates![1])
              : LatLng(0, 0),
          icon: locationPin,
        ),
      };
    }

    void drawPolyline(LatLng destinationLocation) async {
      try {
        updateCurrentMarker();
        PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
          googleApiKey: AppConstData.GOOGLE_MAP_KEY,
          request: PolylineRequest(
            origin: PointLatLng(
              currentLocation.value?.latitude ?? 0,
              currentLocation.value?.longitude ?? 0,
            ),
            destination: PointLatLng(destinationLocation.latitude, destinationLocation.longitude),
            mode: TravelMode.driving,
          ),
        );

        if (result.status == 'OK') {
          List<LatLng> polylineCoordinates =
              result.points.map((point) => LatLng(point.latitude, point.longitude)).toList();

          // Create and add the polyline
          polylines.value.clear();
          PolylineId id = PolylineId('destination');
          Polyline polyline = Polyline(
            polylineId: id,
            points: polylineCoordinates,
            color: AppColor.pinkButton,
            startCap: Cap.roundCap,
            endCap: Cap.roundCap,
            width: 4,
            jointType: JointType.round,
            geodesic: true,
          );

          polylines.value = Set<Polyline>.from(polylines.value)..add(polyline);

          // Animate camera to polyline bounds
          if (polylineCoordinates.isNotEmpty) {
            LatLngBounds bounds = StylistHelperClass().getBoundsFromPolyline(polylineCoordinates);
            mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
          }
          if (polyline.points.last.latitude != item.location!.coordinates![0] &&
              polyline.points.last.longitude != item.location!.coordinates![1]) {
            PolylineResult rs = await polylinePoints.getRouteBetweenCoordinates(
              googleApiKey: AppConstData.GOOGLE_MAP_KEY,
              request: PolylineRequest(
                origin: PointLatLng(
                  polyline.points.last.latitude,
                  polyline.points.last.longitude,
                ),
                destination: PointLatLng(destinationLocation.latitude, destinationLocation.longitude),
                mode: TravelMode.walking,
              ),
            );
            debugPrint("Last Point not match ${rs.status}");
            if (rs.status == "OK") {
              List<LatLng> pCoordinates = rs.points.map((point) => LatLng(point.latitude, point.longitude)).toList();
              Polyline p = Polyline(
                polylineId: PolylineId('walking'),
                points: pCoordinates,
                color: AppColor.pinkButton,
                startCap: Cap.roundCap,
                endCap: Cap.roundCap,
                width: 4.w.toInt(),
                jointType: JointType.round,
                patterns: [
                  PatternItem.dash(2.w),
                  PatternItem.gap(2.w),
                ],
                geodesic: true,
              );
              polylines.value.add(p);
              polylines.notifyListeners();
            }
          }
        }
      } catch (e) {
        debugPrint('Error getting route: $e');
      }
    }

// Update Widget for Polyline and Location Update
    useEffect(() {
      Future.microtask(() {
        if (item.location != null && (item.location!.coordinates?.length ?? 0) > 1 && currentLocation.value != null) {
          drawPolyline(
            LatLng(item.location!.coordinates![0], item.location!.coordinates![1]),
          );
        }
      });
      return () {};
    }, [currentLocation.value, mapController]);
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: isFullScreen ? 0 : MediaQuery.sizeOf(context).height * 0.38,
          child: GoogleMapWidget(
            height: MediaQuery.sizeOf(context).height * (isFullScreen ? 1 : 0.68),
            markers: marker.value,
            polylines: polylines.value,
            mapStyle: MapStyle.normal,
            mapType: MapType.normal,
            zoomLevel: 20,
            onTap: (latlang) {},
            myLocationEnabled: false,
            onCameraMove: (p0) {},
            initialLatlng:
                LatLng(currentLocation.value?.latitude ?? 28.7041, currentLocation.value?.longitude ?? 77.1025),
            onMapCreated: (controller) {
              Future.microtask(() async {
                debugPrint("Map Created");
                mapController = controller;
                if (mapController != null) {
                  setMarker();
                }
              });
            },
          ),
        ),
        Positioned(
          top: 16.h,
          right: 16.w,
          child: Container(
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [
              BoxShadow(
                blurRadius: 4,
                spreadRadius: 0,
                offset: Offset.zero,
                color: Colors.black.withValues(alpha: 0.1),
              )
            ]),
            child: IconButton(
              icon: Icon(
                isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
                color: AppColor.pinkButton,
                size: 28.sp,
              ),
              onPressed: onFullScreenToggle,
            ),
          ),
        ),
      ],
    );
  }
}
