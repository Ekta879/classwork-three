import 'package:material_ui/material_ui.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        filled: true,
        fillColor: colorScheme.primaryContainer,
        labelText: labelText,
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.numbers),
        suffixIcon: IconButton(
          onPressed: () {
            controller.clear();
          },
          icon: Icon(Icons.clear),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      cursorColor: colorScheme.primary,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return errorText;
        }
        if (double.tryParse(value.trim()) == null) {
          return 'Please enter a valid number';
        }
        return null;
      },
    );
  }
}
