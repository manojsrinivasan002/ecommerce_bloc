import 'package:flutter/Material.dart';
import 'package:hive/hive.dart';

class LocationDialog extends StatelessWidget {
  final void Function()? onSave, onCancel;
  final TextEditingController controller;
  const LocationDialog({
    super.key,
    required this.onSave,
    required this.onCancel,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(25),
      ),
      backgroundColor: Colors.grey.shade200,
      title: Row(
        children: [
          Icon(Icons.location_on, color: Colors.black, size: 20),
          SizedBox(width: 10),
          Text("Location", style: TextStyle(color: Colors.black, fontSize: 18)),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            style: TextStyle(color: Colors.black),
            controller: controller,
            cursorColor: Colors.black,
            maxLines: 1,
            maxLength: null,
            decoration: InputDecoration(
              hintText: "Enter your location",
              hintStyle: TextStyle(color: Colors.grey),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
              ),
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              textButton("Save", Colors.black, onSave),
              SizedBox(width: 10),
              textButton("Cancel", Colors.grey, onCancel),
            ],
          ),
        ],
      ),
    );
  }

  Widget textButton(String text, Color? color, void Function()? onPressed) {
    return TextButton(
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: color)),
    );
  }
}
