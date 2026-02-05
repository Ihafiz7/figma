import 'package:figma_conversion/common_widgets/Home.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class Locationscreen extends StatefulWidget {
  const Locationscreen({super.key});

  @override
  State<Locationscreen> createState() => _LocationscreenState();
}

class _LocationscreenState extends State<Locationscreen> {
  Position? _position;
  String? _error;

  Future<void> _getLocation() async {
    try {
      bool enabledLocation = await Geolocator.isLocationServiceEnabled();
      if (!enabledLocation) {
        setState(() {
          _error = "Location Permission truned off";
          return;
        });
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _error = "Location service disabled";
          return;
        });
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _position = position;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  void _goToHome() {
    Navigator.pushReplacement(
      context,
       MaterialPageRoute(
      builder: (_) => Home(
        location:
            _position != null
                ? "${_position!.latitude}, ${_position!.longitude}"
                : "Location not available",
      ),
    ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Enable Location",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "We use your location to show nearby places.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: _position != null
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.location_on, size: 40),
                              const SizedBox(height: 8),
                              Text(
                                "Lat: ${_position!.latitude}",
                                style: const TextStyle(fontSize: 16),
                              ),
                              Text(
                                "Lng: ${_position!.longitude}",
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          )
                        : _error != null
                            ? Text(
                                _error!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.red),
                              )
                            : Image.asset(
                                "assets/images/loc.jpg",
                                fit: BoxFit.contain,
                              ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _getLocation,
                  child: const Text("Use Current Location "),
                ),
              ),

              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _goToHome,
                  child: const Text("Home"),
                ),
              ),
            ],
          ),
        )
      ),
    );
  }
}
