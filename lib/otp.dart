

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OTP extends StatelessWidget {
  const OTP({super.key});

  @override
  Widget build(BuildContext context) {
    final  defaultPinTheme =PinTheme(
      width: 56,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Colors.black
      ),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.transparent)
      )
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("OTP TextField"),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              margin:const EdgeInsets.only(top: 40),
              width: double.infinity,
              child: Column(
                children: [
                   const Text("Verification",style: TextStyle(
                     color: Colors.black,
                     fontSize: 28,
                     fontWeight: FontWeight.bold
                   ),),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 40),
                    child: const Text("Enter the code sent to your number",style: TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                    ),),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 40),
                    child: const Text("+995 123 3456",style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                    ),),
                  ),
                  Pinput(
                    length: 4,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          border: Border.all(color: Colors.green),
                        )
                      ),
                    onCompleted: (pin) => debugPrint(pin),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
