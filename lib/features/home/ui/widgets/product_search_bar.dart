import 'package:flutter/material.dart';

class ProductSearchBar extends StatelessWidget {
  ProductSearchBar({
    super.key, required this.controller,
  });
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller:controller ,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        hintText: "Search",
        prefixIcon: Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:BorderSide.none, ),
        focusedErrorBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:BorderSide.none,
        ) ,
        filled: true,
        fillColor: Colors.grey.shade200,


      ),
    );
  }
}