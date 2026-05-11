import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../models/field_model.dart';
import '../models/location_model.dart';
import '../models/tracking_session.dart';
import '../providers/tracking_notifier.dart';
import '../services/area_calculator.dart';
import '../services/location_service.dart';
import '../utils/app_constants.dart';
import '../widgets/accuracy_warning_banner.dart';
import '../widgets/coordinates_card.dart';
import '../widgets/field_summary_card.dart';
import '../widgets/mapping_control_button.dart';
import '../widgets/tracking_info_panel.dart';

// ── Map style ─────────────────────────────────────────────────────────────────
const String _kDarkMapStyle = '''
[
  {"elementType":"geometry","stylers":[{"color":"#1a1a2e"}]},
  {"elementType":"labels.icon","stylers":[{"visibility":"off"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#757575"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#212121"}]},
  {"featureType":"road","elementType":"geometry","stylers":[{"color":"#2c2c54"}]},
  {"featureType":"road","elementType":"labels.text.fill","stylers":[{"color":"#9E9E9E"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#000000"}]},
  {"featureType":"poi","stylers":[{"visibility":"off"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]}
]
''';

/// Main screen — aggregates Phase 1 (permission/GPS), Phase 2 (live tracking),
/// and Phase 3 (polygon creation, area display).
class MapScreen extends StatefulWidget {
  final FieldModel? viewField;
  const MapScreen({super.key, this.viewField});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with WidgetsBindingObserver {
  // ── Phase-1 bootstrap ──────────────────────────────────────────────────────
  LocationStatus _locationStatus = LocationStatus.initial;
  LocationModel? _bootstrapLocation;

  // ── Map controller ─────────────────────────────────────────────────────────
  GoogleMapController? _mapController;

  // ── Tracking notifier ref (camera follow + polygon fit) ────────────────────
  TrackingNotifier? _trackingNotifier;
  TrackingStatus? _prevStatus; // detect status transitions

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (widget.viewField != null) {
      _locationStatus = LocationStatus.success;
      _bootstrapLocation = LocationModel(
        latitude: widget.viewField!.coordinates.first.latitude,
        longitude: widget.viewField!.coordinates.first.longitude,
        accuracy: 0,
        timestamp: DateTime.now(),
      );
    } else {
      _initLocation();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final notifier = context.read<TrackingNotifier>();
    if (_trackingNotifier != notifier) {
      _trackingNotifier?.removeListener(_onTrackingUpdate);
      _trackingNotifier = notifier;
      notifier.addListener(_onTrackingUpdate);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _trackingNotifier?.removeListener(_onTrackingUpdate);
    _mapController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (widget.viewField != null) return;
    if (state == AppLifecycleState.resumed &&
        (_locationStatus == LocationStatus.permissionDenied ||
            _locationStatus == LocationStatus.serviceDisabled)) {
      _initLocation();
    }
  }

  // ── Tracking listener ──────────────────────────────────────────────────────

  void _onTrackingUpdate() {
    final n = _trackingNotifier;
    if (n == null) return;

    // Camera follow while tracking.
    if (n.isTracking && n.currentLocation != null) {
      _mapController?.animateCamera(
        CameraUpdate.newLatLng(
            LatLng(n.currentLocation!.latitude, n.currentLocation!.longitude)),
      );
    }

    // Fit camera to polygon bounds when tracking just completed.
    if (n.status == TrackingStatus.completed &&
        _prevStatus != TrackingStatus.completed &&
        n.fieldPoints.length >= AreaCalculator.minPoints) {
      _fitCameraToPolygon(n.fieldPoints);
    }

    _prevStatus = n.status;
  }

  void _fitCameraToPolygon(List<LatLng> points) {
    final bounds = AreaCalculator.computeBounds(points);
    _mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 64),
    );
  }

  // ── Phase-1 location bootstrap ─────────────────────────────────────────────

  Future<void> _initLocation() async {
    setState(() => _locationStatus = LocationStatus.loading);

    final permStatus = await LocationService.requestPermission();
    if (permStatus != LocationStatus.success) {
      setState(() => _locationStatus = permStatus);
      return;
    }

    final location = await LocationService.getCurrentLocation();
    if (location == null) {
      setState(() => _locationStatus = LocationStatus.error);
      return;
    }

    setState(() {
      _bootstrapLocation = location;
      _locationStatus = LocationStatus.success;
    });

    _animateCameraTo(location);
  }

  void _animateCameraTo(LocationModel loc) {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(loc.latitude, loc.longitude),
          zoom: AppConstants.defaultMapZoom,
        ),
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.agriculture, size: 22, color: Color(0xFF69F0AE)),
          const SizedBox(width: 8),
          Text(widget.viewField != null ? widget.viewField!.fieldName : AppConstants.appTitle),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.my_location_rounded),
          tooltip: 'Re-centre',
          onPressed: () {
            final loc =
                _trackingNotifier?.currentLocation ?? _bootstrapLocation;
            if (loc != null) _animateCameraTo(loc);
          },
        ),
      ],
      systemOverlayStyle: SystemUiOverlayStyle.light,
    );
  }

  Widget _buildBody() {
    return switch (_locationStatus) {
      LocationStatus.initial || LocationStatus.loading => _buildLoading(),
      LocationStatus.permissionDenied => _buildError(
          icon: Icons.location_off_rounded,
          title: 'Location Permission Denied',
          message: 'Grant location access to start mapping your field.',
          actionLabel: 'Try Again',
          onAction: _initLocation,
        ),
      LocationStatus.permissionDeniedForever => _buildError(
          icon: Icons.settings_rounded,
          title: 'Permission Permanently Denied',
          message: 'Open Settings and enable location permission manually.',
          actionLabel: 'Open Settings',
          onAction: LocationService.openAppSettings,
        ),
      LocationStatus.serviceDisabled => _buildError(
          icon: Icons.gps_off_rounded,
          title: 'GPS Disabled',
          message: 'Enable GPS / location services to continue.',
          actionLabel: 'Enable GPS',
          onAction: LocationService.openLocationSettings,
        ),
      LocationStatus.error => _buildError(
          icon: Icons.error_outline_rounded,
          title: 'Location Error',
          message: 'Failed to obtain GPS position. Please retry.',
          actionLabel: 'Retry',
          onAction: _initLocation,
        ),
      LocationStatus.success => _buildMapStack(),
    };
  }

  // ── State widgets ──────────────────────────────────────────────────────────

  Widget _buildLoading() => Container(
        color: const Color(0xFF0d0d0d),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 52,
                height: 52,
                child: CircularProgressIndicator(
                    strokeWidth: 3, color: Color(0xFF00E676)),
              ),
              const SizedBox(height: 22),
              Text('Acquiring GPS signal…',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 15)),
              const SizedBox(height: 6),
              Text('Ensure GPS is enabled for best accuracy.',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.4),
                      fontSize: 12)),
            ],
          ),
        ),
      );

  Widget _buildError({
    required IconData icon,
    required String title,
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
  }) =>
      Container(
        color: const Color(0xFF0d0d0d),
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: const Color(0xFF4CAF50).withValues(alpha: 0.4),
                      width: 1.5),
                ),
                child: Icon(icon, size: 46, color: const Color(0xFF66BB6A)),
              ),
              const SizedBox(height: 22),
              Text(title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w700),
                  textAlign: TextAlign.center),
              const SizedBox(height: 10),
              Text(message,
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.55),
                      fontSize: 13,
                      height: 1.5),
                  textAlign: TextAlign.center),
              const SizedBox(height: 28),
              SizedBox(
                width: 190,
                height: 46,
                child: ElevatedButton(
                  onPressed: onAction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(actionLabel,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14)),
                ),
              ),
            ],
          ),
        ),
      );

  // ── Map stack ─────────────────────────────────────────────────────────────

  Widget _buildMapStack() {
    final bootstrapLatLng = LatLng(
      _bootstrapLocation!.latitude,
      _bootstrapLocation!.longitude,
    );

    return Stack(
      children: [
        // ── 1. Google Map ─────────────────────────────────────────────────────
        Selector<TrackingNotifier, _MapRenderData>(
          selector: (_, n) => _MapRenderData(
            points: n.fieldPoints,
            currentLocation: n.currentLocation,
            isTracking: n.isTracking,
            isCompleted: n.isCompleted,
            mappingMode: n.mappingMode,
          ),
          shouldRebuild: (p, n) => p != n,
          builder: (_, data, __) => GoogleMap(
            style: _kDarkMapStyle,
            onMapCreated: (ctrl) {
              _mapController = ctrl;
              if (widget.viewField != null) {
                Future.delayed(const Duration(milliseconds: 300), () {
                  if (mounted) _fitCameraToPolygon(widget.viewField!.coordinates);
                });
              } else {
                _animateCameraTo(_bootstrapLocation!);
              }
            },
            initialCameraPosition: CameraPosition(
              target: bootstrapLatLng,
              zoom: AppConstants.defaultMapZoom,
            ),
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: true,
            mapType: MapType.hybrid,
            onTap: (LatLng point) {
              final n = context.read<TrackingNotifier>();
              if (n.isTracking && n.mappingMode == MappingMode.manual) {
                n.addManualPoint(point);
              }
            },

            // ── Polyline (tracking) ───────────────────────────────────────────
            polylines: !data.isCompleted && data.points.length > 1
                ? {
                    Polyline(
                      polylineId: const PolylineId('live_path'),
                      points: data.points,
                      color: const Color(0xFF00E676),
                      width: 5,
                      jointType: JointType.round,
                      startCap: Cap.roundCap,
                      endCap: Cap.roundCap,
                    ),
                  }
                : {},

            // ── Closed polygon (completed) ────────────────────────────────────
            polygons: widget.viewField != null
                ? {
                    Polygon(
                      polygonId: const PolygonId('saved_polygon'),
                      points: widget.viewField!.coordinates,
                      strokeColor: const Color(0xFF00E676),
                      strokeWidth: 3,
                      fillColor: const Color(0xFF00E676).withValues(alpha: 0.18),
                    ),
                  }
                : (data.isCompleted || (data.isTracking && data.mappingMode == MappingMode.manual)) && data.points.length >= 3
                    ? {
                        Polygon(
                          polygonId: const PolygonId('field_polygon'),
                          points: data.points,
                          strokeColor: const Color(0xFF00E676),
                          strokeWidth: 3,
                          fillColor:
                              const Color(0xFF00E676).withValues(alpha: 0.18),
                        ),
                      }
                    : {},

            // ── Current position marker ───────────────────────────────────────
            markers: {
              if (data.currentLocation != null)
                Marker(
                  markerId: const MarkerId('current_pos'),
                  position: LatLng(
                    data.currentLocation!.latitude,
                    data.currentLocation!.longitude,
                  ),
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                    data.isTracking
                        ? BitmapDescriptor.hueGreen
                        : BitmapDescriptor.hueAzure,
                  ),
                  infoWindow: InfoWindow(
                    title: 'Your Location',
                    snippet: data.currentLocation!.coordinatesDisplay,
                  ),
                ),
              if (data.mappingMode == MappingMode.manual)
                ...data.points.asMap().entries.map((e) => Marker(
                      markerId: MarkerId('manual_point_${e.key}'),
                      position: e.value,
                      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
                    )),
            },
          ),
        ),

        // ── 2. Validation error snackbar trigger ──────────────────────────────
        _ValidationErrorListener(),

        // ── 3. Accuracy warning (top) ─────────────────────────────────────────
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: AccuracyWarningBanner(),
        ),

        // ── 4. Coordinates card (top-left) ────────────────────────────────────
        Positioned(
          top: 12,
          left: 12,
          child: Selector<TrackingNotifier, LocationModel?>(
            selector: (_, n) => n.currentLocation ?? _bootstrapLocation,
            builder: (_, loc, __) {
              final display = loc ?? _bootstrapLocation;
              if (display == null) return const SizedBox();
              return CoordinatesCard(
                latitude: display.latitudeDisplay,
                longitude: display.longitudeDisplay,
                accuracy: display.accuracy,
              );
            },
          ),
        ),

        // ── 5. Map-type badge (top-right) ─────────────────────────────────────
        Positioned(
          top: 12,
          right: 12,
          child: _MapTypeBadge(),
        ),

        // ── 6. Tracking info panel (above button, Phase 2) ────────────────────
        if (widget.viewField == null)
          const Positioned(
            bottom: 180,
            left: 0,
            right: 0,
            child: TrackingInfoPanel(),
          ),

        // ── 7. Field summary card (above button, Phase 3) ─────────────────────
        if (widget.viewField == null)
          const Positioned(
            bottom: 86,
            left: 0,
            right: 0,
            child: FieldSummaryCard(),
          ),
        if (widget.viewField != null)
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: FieldSummaryCard(staticField: widget.viewField),
          ),

        // ── 8. Control button (bottom) ────────────────────────────────────────
        if (widget.viewField == null)
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: MappingControlButton(),
          ),
      ],
    );
  }
}

// ── Validation error listener ─────────────────────────────────────────────────

/// Invisible widget that shows a SnackBar when a validation error is set.
class _ValidationErrorListener extends StatefulWidget {
  @override
  State<_ValidationErrorListener> createState() =>
      _ValidationErrorListenerState();
}

class _ValidationErrorListenerState extends State<_ValidationErrorListener> {
  String? _lastError;

  @override
  Widget build(BuildContext context) {
    return Selector<TrackingNotifier, String?>(
      selector: (_, n) => n.errorMessage,
      builder: (ctx, error, _) {
        if (error != null && error != _lastError) {
          _lastError = error;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded,
                        color: Colors.white, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Text(error,
                            style: const TextStyle(color: Colors.white))),
                  ],
                ),
                backgroundColor: const Color(0xFFB71C1C),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                duration: const Duration(seconds: 4),
              ),
            );
          });
        }
        return const SizedBox.shrink();
      },
    );
  }
}

// ── Helper data class (Selector equality) ────────────────────────────────────

class _MapRenderData {
  final List<LatLng> points;
  final LocationModel? currentLocation;
  final bool isTracking;
  final bool isCompleted;
  final MappingMode mappingMode;

  const _MapRenderData({
    required this.points,
    required this.currentLocation,
    required this.isTracking,
    required this.isCompleted,
    required this.mappingMode,
  });

  @override
  bool operator ==(Object other) =>
      other is _MapRenderData &&
      other.points.length == points.length &&
      other.currentLocation?.latitude == currentLocation?.latitude &&
      other.currentLocation?.longitude == currentLocation?.longitude &&
      other.isTracking == isTracking &&
      other.isCompleted == isCompleted &&
      other.mappingMode == mappingMode;

  @override
  int get hashCode => Object.hash(points.length, currentLocation?.latitude,
      currentLocation?.longitude, isTracking, isCompleted, mappingMode);
}

// ── Map type badge ────────────────────────────────────────────────────────────

class _MapTypeBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: const Color(0xFF4CAF50).withValues(alpha: 0.5),
              width: 1),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.satellite_alt_rounded,
                size: 13, color: Color(0xFF69F0AE)),
            SizedBox(width: 5),
            Text('HYBRID',
                style: TextStyle(
                    color: Color(0xFF69F0AE),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2)),
          ],
        ),
      );
}
