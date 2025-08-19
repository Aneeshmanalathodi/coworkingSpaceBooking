// // ui/screens/map_screen.dart
// import 'package:coworkingspacebooking/application/spaceState.dart';
// import 'package:coworkingspacebooking/application/spacebloc.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;

// class MapScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Workspace Locations'),
//       ),
//       body: BlocBuilder<SpaceBloc, SpaceState>(
//         builder: (context, state) {
//           if (state is SpaceLoaded) {
//             return GoogleMap(
//               initialCameraPosition: CameraPosition(
//                 target: LatLng(
//                   state.spaces.first.latitude,
//                   state.spaces.first.longitude,
//                 ),
//                 zoom: 12,
//               ),
//               markers: state.spaces.map((space) => Marker(
//                 markerId: MarkerId(space.id),
//                 position: LatLng(space.latitude, space.longitude),
//                 infoWindow: InfoWindow(
//                   title: space.name,
//                   snippet: '\$${space.pricePerHour}/hr',
//                 ),
//                 icon: BitmapDescriptor.defaultMarkerWithHue(
//                   BitmapDescriptor.hueAzure,
//                 ),
//               )).toSet(),
//             );
//           } else if (state is SpaceError) {
//             return Center(child: Text(state.message));
//           }
//           return Center(child: CircularProgressIndicator());
//         },
//       ),
//     );
//   }
// }



import 'package:coworkingspacebooking/application/spaceState.dart' show SpaceState, SpaceLoaded, SpaceError;
import 'package:coworkingspacebooking/application/spacebloc.dart';
import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;
  final LatLng _fallbackLocation = const LatLng(37.422, -122.084); // Googleplex as fallback

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workspace Locations'),
      ),
      body: BlocBuilder<SpaceBloc, SpaceState>(
        builder: (context, state) {
          if (state is SpaceLoaded) {
            if (state.spaces.isEmpty) {
              return _buildEmptyState();
            }
            return _buildMap(state.spaces);
          } else if (state is SpaceError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildMap(List<Space> spaces) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: _getInitialLocation(spaces),
        zoom: 12,
      ),
      markers: _createMarkers(spaces),
      onMapCreated: (controller) {
        _mapController = controller;
      },
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      zoomControlsEnabled: false,
    );
  }

  LatLng _getInitialLocation(List<Space> spaces) {
    try {
      return LatLng(
        spaces.first.latitude,
        spaces.first.longitude,
      );
    } catch (e) {
      return _fallbackLocation;
    }
  }

  Set<Marker> _createMarkers(List<Space> spaces) {
    return spaces.map((space) => Marker(
      markerId: MarkerId(space.id),
      position: LatLng(space.latitude, space.longitude),
      infoWindow: InfoWindow(
        title: space.name,
        snippet: '\$${space.pricePerHour}/hr',
      ),
      icon: BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueAzure,
      ),
    )).toSet();
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.location_off, size: 48),
          SizedBox(height: 16),
          Text('No workspace locations available'),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }
}