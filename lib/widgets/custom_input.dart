import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  // Mengubah label menjadi hintText agar tidak mengambang
  final String hintText;
  final TextEditingController controller;
  final IconData icon;

  const CustomInput({
    super.key,
    required this.hintText, // Menggunakan hintText
    required this.controller,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.black), // Teks input hitam
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey),
        hintText: hintText, // Menggunakan hintText
        filled: true,
        fillColor: Colors.white, // Latar belakang putih
        contentPadding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 15.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10), // Sudut bulat
          borderSide: BorderSide.none, // Hilangkan border luar
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}