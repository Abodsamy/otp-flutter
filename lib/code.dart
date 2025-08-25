

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class abod extends StatelessWidget {
  const abod({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "عقاري",
      home: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 50,
              ),
              const CircleAvatar(
                backgroundImage: NetworkImage(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRJGqabre3B56LkfVKe5RUQqqKTqFvToAdxQ&usqp=CAU"),
                radius: 50,
              ),
              const SizedBox(
                height: 30,
              ),
              const Text(
                "اعادة تعيين كلمة المرور",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              const SizedBox(
                height: 40,
              ),
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)),
                      hintText: "ادخل الكود",
                      suffixIcon: Icon(Icons.qr_code)),
                ),
              ),
              SizedBox(height: 40,),
              ElevatedButton(
                onPressed: () {},
                child: const Text(
                  'ارسال الكود',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown,
                    padding: EdgeInsets.symmetric(horizontal: 100,vertical: 10)),
              ),
              const SizedBox(
                height:60,
              ),
              const CircleAvatar(
                backgroundImage: NetworkImage(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRJGqabre3B56LkfVKe5RUQqqKTqFvToAdxQ&usqp=CAU"),
                radius: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }
}