import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lovoj/app/aap_widgets/google_map/map_style_json.dart';

class GoogleMapWidget extends HookWidget {
  final double? width;
  final double? height;
  final Set<Marker> markers;
  final Set<Polyline> polylines;
  final bool myLocationEnabled;
  final bool myLocationButtonEnabled;
  final double zoomLevel;
  final LatLng? initialLatlng;
  final Function(LatLng latlang)? onTap;
  final Function(LatLng latlang)? onLongPress;
  final Function(GoogleMapController controller)? onMapCreated;
  final Function(CameraPosition)? onCameraMove;
  final String mapStyle;
  final MapType mapType;
  GoogleMapWidget({
    super.key,
    this.width,
    this.height,
    this.markers = const <Marker>{},
    this.polylines = const <Polyline>{},
    this.myLocationEnabled = true,
    this.myLocationButtonEnabled = false,
    this.zoomLevel = 20,
    this.onTap,
    this.onMapCreated,
    this.onLongPress,
    this.initialLatlng,
    this.onCameraMove,
    this.mapStyle = MapStyle.greyScale,
    this.mapType = MapType.normal,
  });

  @override
  Widget build(BuildContext context) {
    useEffect(() {
      return null;
    }, [height]);
    return AnimatedContainer(
      duration: Duration(milliseconds: 700),
      width: width ?? double.maxFinite,
      height: height ?? 500.h,
      child: GoogleMap(
        style: mapStyle,
        padding: EdgeInsets.only(left: 100.w),
        markers: markers,
        polylines: polylines,
        trafficEnabled: false,
        compassEnabled: false,
        buildingsEnabled: false,
        mapToolbarEnabled: false,
        onTap: onTap,
        indoorViewEnabled: false,
        onLongPress: onLongPress,
        mapType: mapType,
        zoomControlsEnabled: false,
        minMaxZoomPreference: MinMaxZoomPreference(10, zoomLevel),
        initialCameraPosition: CameraPosition(target: initialLatlng ?? LatLng(28.7041, 77.1025)),
        onMapCreated: (controller) {
          if (onMapCreated != null) {
            onMapCreated!(controller);
          }
        },
        onCameraMove: onCameraMove,
        myLocationButtonEnabled: myLocationButtonEnabled,
        myLocationEnabled: myLocationEnabled,
      ),
    );
  }
}
