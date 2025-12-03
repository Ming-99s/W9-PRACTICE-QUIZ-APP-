import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton(this.label, {super.key, required this.onTap, this.icon});

  final IconData? icon;
  final String label;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 12, 63, 158),
            offset: Offset(-5, 5),
          ),
        ],
      ),

      child: ElevatedButton.icon(
        icon: icon != null
            ? Icon(icon, color: Color.fromARGB(255, 12, 63, 158))
            : SizedBox.shrink(),
        label: Text(
          label,
          style: TextStyle(color: Color.fromARGB(255, 12, 63, 158)),
        ),
        onPressed: onTap,

        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
        ),
      ),
    );
  }
}
