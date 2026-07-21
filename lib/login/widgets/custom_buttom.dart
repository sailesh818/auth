import 'package:flutter/material.dart';


class CustomButton extends StatelessWidget {

  final bool loading;
  final VoidCallback onPressed;
  final String text;


  const CustomButton({
    super.key,
    required this.loading,
    required this.onPressed,
    required this.text,
  });


  @override
  Widget build(BuildContext context) {


    return SizedBox(

      width: double.infinity,

      height: 50,


      child: ElevatedButton(

        onPressed:
        loading ? null : onPressed,


        child: loading

        ? const CircularProgressIndicator(
            color: Colors.white,
          )

        : Text(
            text,
            style: const TextStyle(
              fontSize: 17,
            ),
          ),
      ),
    );
  }
}