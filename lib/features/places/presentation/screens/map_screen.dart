import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:daleelak/features/places/presentation/cubit/place_cubit.dart';
import 'package:daleelak/features/places/presentation/cubit/place_state.dart';
import 'package:daleelak/features/places/presentation/screens/place_detailes_screen.dart';

class MainMapScreen extends StatefulWidget {
  const MainMapScreen({super.key});

  @override
  State<MainMapScreen> createState() => _MainMapScreenState();
}

class _MainMapScreenState extends State<MainMapScreen> {
  GoogleMapController? _mapController;

  static const LatLng _centerSyria = LatLng(34.8021, 38.9968);

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _goToMyLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('الرجاء تفعيل خدمة الموقع (GPS) في جهازك'),
          ),
        );
      }
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    if (permission == LocationPermission.deniedForever) return;

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude),
          14.0,
        ),
      );
    } catch (e) {
      debugPrint("Error getting location: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          BlocBuilder<PlaceCubit, PlaceState>(
            builder: (context, state) {
              if (state is PlaceLoaded) {
                final Set<Marker> markers = state.places.map((place) {
                  return Marker(
                    markerId: MarkerId(place.id),
                    position: LatLng(place.latitude, place.longitude),
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                      isDark
                          ? BitmapDescriptor.hueAzure
                          : BitmapDescriptor.hueViolet,
                    ),
                    infoWindow: InfoWindow(
                      title: place.name,
                      snippet: place.city,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlaceDetailsScreen(place: place),
                        ),
                      ),
                    ),
                  );
                }).toSet();

                return GoogleMap(
                  initialCameraPosition: const CameraPosition(
                    target: _centerSyria,
                    zoom: 7,
                  ),
                  markers: markers,
                  onMapCreated: (controller) => _mapController = controller,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                  compassEnabled: false,
                );
              } else if (state is PlaceError) {
                return Center(child: Text(state.message));
              }
              return Center(
                child: CircularProgressIndicator(color: theme.primaryColor),
              );
            },
          ),

          Positioned(bottom: 100, left: 30, child: _buildLocationBtn(theme)),

          Positioned(
            bottom: 100,
            right: 30,
            child: Column(
              children: [
                _buildZoomAction(theme, Icons.add, () {
                  _mapController?.animateCamera(CameraUpdate.zoomIn());
                }),
                const SizedBox(height: 12),
                _buildZoomAction(theme, Icons.remove, () {
                  _mapController?.animateCamera(CameraUpdate.zoomOut());
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationBtn(ThemeData theme) {
    return InkWell(
      onTap: _goToMyLocation,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: theme.primaryColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: theme.primaryColor.withOpacity(0.35),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Icon(
          Icons.my_location_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }

  Widget _buildZoomAction(ThemeData theme, IconData icon, VoidCallback onTap) {
    final isDark = theme.brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? theme.cardColor : Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: theme.primaryColor, size: 22),
      ),
    );
  }
}
