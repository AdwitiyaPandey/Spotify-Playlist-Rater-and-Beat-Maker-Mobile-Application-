import 'package:material_ui/material_ui.dart';

class MyTextFormFieldWidgets extends StatelessWidget {
  const MyTextFormFieldWidgets({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.errorText = 'This field is required',
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.isObscure = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onFieldSubmitted,
  });

  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final String errorText;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final bool isObscure;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onFieldSubmitted;

  static const _green = Color(0xFF1DB954);
  static const _fieldColor = Color(0xFF292929);
  static const _errorColor = Color(0xFFFF7777);

  String? _validate(String? value) {
    if (value == null || value.trim().isEmpty) return errorText;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder outlineBorder(Color color, {double width = 1}) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: isObscure,
      onFieldSubmitted: onFieldSubmitted,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      cursorColor: _green,
      validator: validator ?? _validate,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: const TextStyle(color: Colors.white70),
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
        errorStyle: const TextStyle(color: _errorColor),
        filled: true,
        fillColor: _fieldColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        border: outlineBorder(Colors.transparent),
        enabledBorder: outlineBorder(Colors.white12),
        focusedBorder: outlineBorder(_green, width: 1.5),
        errorBorder: outlineBorder(_errorColor),
        focusedErrorBorder: outlineBorder(_errorColor, width: 1.5),
      ),
    );
  }
}
