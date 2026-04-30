import 'package:flutter/material.dart';

import 'package:almasar_project/feature/login/ui/welcomePage.dart';
class create extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        title: Text("تسجيل الدخول"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new), // شكل السهم (IOS style)
          onPressed: () {
            Navigator.pop(context); // دي الوظيفة اللي بترجعك للصفحة اللي فاتت
          },
        ),
        backgroundColor: Color(0xFF137A92), // اللون اللي انت مستخدمه في الصور
      ),
      body: SafeArea(child:
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: MediaQuery
                .of(context)
                .size
                .height * 0.2, // Responsive height
            child: Center(
              child: Image.asset("assets/images/Almasar-logo 1.png"),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(50),
              decoration: BoxDecoration(
                color: Colors.lightBlue,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "أهلاً بك نحن سعداء بعودتك",
                    style: TextStyle(color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),

                  TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "الاسم بالكامل  ",
                      prefixIcon: const Icon(
                          Icons.person, color: Colors.lightBlue),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "البريد الاكتروني ",
                      prefixIcon: const Icon(
                          Icons.phone_outlined, color: Colors.lightBlue),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "رقم الهاتف",
                      prefixIcon: const Icon(
                          Icons.phone_outlined, color: Colors.lightBlue),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  TextField(
                    textAlign: TextAlign.right,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "كلمة المرور",
                      prefixIcon: const Icon(
                          Icons.lock_outline, color: Colors.lightBlue),
                      suffixIcon: const Icon(
                          Icons.visibility_outlined, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),


                  SizedBox(height: 10,),
                  SizedBox(
                    width: 200,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        foregroundColor: Colors.lightBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius
                            .circular(10)),
                      ),
                      onPressed: () {},
                      child: const Text("انشاء الحساب  "),
                    ),
                  ),
                  SizedBox(height: 5,),


                ],
              ),
            ),
          ),
          Container(
            height: 70,
            color: Colors.lightBlue,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home_rounded, color: Colors.lightBlue, size: 30),
                  Icon(Icons.notifications_none_rounded, color: Colors.grey,
                      size: 30),
                  Icon(Icons.calendar_month_rounded, color: Colors.grey,
                      size: 30),
                  Icon(Icons.person_outline_rounded, color: Colors.grey,
                      size: 30),
                ],
              ),
            ),

          ),

        ],
      ),
      ),
    );
  }
}
