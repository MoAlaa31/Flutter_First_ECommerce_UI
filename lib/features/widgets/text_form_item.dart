import 'package:flutter/material.dart';
import 'package:mobile_test/cores/resources/app_colors.dart';


class TextFormItem_ extends StatefulWidget {
  const TextFormItem_({super.key, required this.isPassword, required this.hintText, required this.label});
  final bool isPassword;
  final String hintText;
  final String label;

  @override
  State<TextFormItem_> createState() => _TextFormItem_State();
}

class _TextFormItem_State extends State<TextFormItem_> {
  bool isHidden = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.isPassword ? isHidden:false,
      decoration: InputDecoration(
        filled: true,
        suffixIcon: widget.isPassword ?
        GestureDetector(
            onTap: (){
              setState(() {
                isHidden =! isHidden;
              });
            },
            child: isHidden?
            Icon(Icons.visibility_off, color: AppColors.primaryColor):
            Icon(Icons.remove_red_eye, color: AppColors.primaryColor)
        )
        : null,
        fillColor: Color(0xffF3F3F3),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        labelText: widget.label,
        labelStyle: TextStyle(color: Color(0xffAC8E71), fontSize: 20),
        hintText: widget.hintText,
      ),
    );
  }
}

