import 'package:ecommerce_bloc/core/utils/location_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MySliverBar extends StatelessWidget {
  const MySliverBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      scrolledUnderElevation: 0,
      backgroundColor: Colors.grey.shade300,
      pinned: true,
      leading: Row(
        children: [
          Text(
            "Home: ",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          FutureBuilder<String?>(
            future: LocationService().getLocation(),
            builder: (context, snapshot) {
              final location = snapshot.data ?? "Add your location";
              return Text(location);
            },
          ),
        ],
      ),
      actions: [Text("Zayno", style: GoogleFonts.fascinate(fontSize: 18))],
    );
  }
}
