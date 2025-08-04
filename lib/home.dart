import 'package:flutter/material.dart';

import 'components/customtextfiledwidget/customelevatedbuttonwidget/custom_elevated_button.dart';
import 'components/customtextfiledwidget/custom_textfield.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController _nameController=TextEditingController();
  TextEditingController _passwordController=TextEditingController();
  bool _obscurePassword=true;
  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amberAccent,
          title: Text("Registration"),
        ),
      body: Column(
        children: [
          SizedBox(height: 10,),
          CustomTextField(

            controller: _nameController,
            labelText: "Full Name",
            hintText: "Enter your name",
            isPassword: false,
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.symmetric(horizontal: 16),
            // boxDecoration: BoxDecoration(
            //   //color: Colors.blue.shade50,
            //   borderRadius: BorderRadius.circular(15),
            //   // boxShadow: [
            //   //   BoxShadow(
            //   //     color: Colors.black12,
            //   //     blurRadius: 6,
            //   //     offset: Offset(0, 3),
            //   //   )
            //   // ],
            // ),
          ),

          CustomTextField(
            controller: _passwordController,
            labelText: 'Password',
            hintText: 'Enter your password',
            isPassword: true,
            isObscure: _obscurePassword,
            togglePasswordVisibility: _togglePasswordVisibility,
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),

          SizedBox(height: 10,),

          CustomButton(
            text: "Submit",
            onPressed: () {
              print("Button pressed!");
            },
            margin: const EdgeInsets.only(top: 20),


            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 70,vertical: 10),
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          )



        ],
      ),
    );
  }
}
