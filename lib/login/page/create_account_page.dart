
import 'package:flutter/material.dart';
import 'package:flutter_application_1/home/home_page.dart';
import 'package:flutter_application_1/login/services/auth_services.dart';
import 'package:flutter_application_1/login/widgets/custom_buttom.dart';
import 'package:flutter_application_1/login/widgets/custom_text_field.dart';


class CreateAccountPage extends StatefulWidget {

  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() =>
      _CreateAccountPageState();
}

class _CreateAccountPageState
    extends State<CreateAccountPage> {

  final email =
      TextEditingController();

  final password =
      TextEditingController();

  final confirmPassword =
      TextEditingController();



  bool loading = false;
  bool hidePassword = true;
  bool hideConfirm = true;



  Future signup() async {


    setState(() {
      loading = true;
    });



    String? result =
    await AuthService.createAccount(

      email.text.trim(),

      password.text.trim(),

      confirmPassword.text.trim(),

    );



    setState(() {
      loading = false;
    });



    if(result != null){

      ScaffoldMessenger.of(context)
      .showSnackBar(
        SnackBar(
          content: Text(result),
        ),
      );

      return;
    }




    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
        const HomePage(),
      ),
    );

  }




  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Create Account"),
      ),



      body: Padding(

        padding:
        const EdgeInsets.all(20),


        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children: [



            CustomTextField(

              controller: email,

              label: "Email",

              icon: Icons.email,

            ),



            const SizedBox(height:15),



            CustomTextField(

              controller: password,

              label: "Password",

              icon: Icons.lock,

              obscureText: hidePassword,

              showPasswordIcon: true,


              onPressed: (){

                setState(() {

                  hidePassword =
                  !hidePassword;

                });

              },

            ),



            const SizedBox(height:15),



            CustomTextField(

              controller: confirmPassword,

              label:
              "Confirm Password",

              icon:
              Icons.lock_outline,


              obscureText:
              hideConfirm,


              showPasswordIcon:
              true,


              onPressed: (){

                setState(() {

                  hideConfirm =
                  !hideConfirm;

                });

              },

            ),




            const SizedBox(height:25),



            CustomButton(

              loading: loading,

              text:
              "Create Account",

              onPressed: signup,

            )


          ],

        ),

      ),

    );

  }

}