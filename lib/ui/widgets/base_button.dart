

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BaseButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const BaseButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
  return SizedBox(
    width: double.infinity,
    height: 52,
    child:ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor:const Color(0xFF5C46F9),
        foregroundColor:Colors.white,
        elevation:0,
        shape:RoundedRectangleBorder(
          borderRadius:BorderRadius.circular(12),
        ),
      ),
      child:Text(
        title,
        style: const TextStyle(
          fontSize:16,
          fontWeight:FontWeight.w600,
        ),
      ),
    ),
  );
  }
  
}