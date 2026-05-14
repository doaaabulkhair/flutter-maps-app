import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var myMarkers = HashSet<Marker>();
  var myPolygons = HashSet<Polygon>();

  @override
  void initState() {
    super.initState();

    //  Polygon
    myPolygons.add(
      Polygon(
        polygonId: const PolygonId('cairo_area'),
        points: const [
          LatLng(30.0444, 31.2357),
          LatLng(30.0500, 31.2400),
          LatLng(30.0600, 31.2450),
          LatLng(30.0650, 31.2300),
        ],
        strokeWidth: 3,
        strokeColor: Colors.red,
        fillColor: Colors.red.withOpacity(0.2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google Map"),
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              zoom: 15,
              target: LatLng(30.0444, 31.2357),
            ),
            onMapCreated: (GoogleMapController googlemapcontroller) {
              setState(() {
                myMarkers.add(
                  Marker(
                    markerId: const MarkerId('1'),
                    position: const LatLng(30.0444, 31.2357),
                    infoWindow: const InfoWindow(
                      title: 'Egypt',
                      snippet: 'please share Cairo on social media',
                    ),
                    onTap: () {
                      print('Marker tapped');
                    },
                  ),
                );
              });
            },
            markers: myMarkers,
            polygons: myPolygons,

          ),

          // صورة على  الخريطة
          Container(
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              "assets/images/google-maps.jpg",
              width: 100,
              height: 100,
            ),
          ),

          // Text تحت الخريطة
          Container(
            alignment: Alignment.bottomCenter,
            padding: const EdgeInsets.all(10),
            child: const Text(
              "share",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
