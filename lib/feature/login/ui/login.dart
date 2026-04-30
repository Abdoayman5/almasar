
import 'package:almasar_project/feature/login/ui/createAccount.dart';
import 'package:flutter/material.dart';
import 'package:almasar_project/feature/login/ui/login_2.dart';
class FirstScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(
        title:  Text("لعوده الى الصفحة الرئيسية "),
        leading: IconButton(
          icon:  Icon(Icons.arrow_back_ios_new), // شكل السهم (IOS style)
          onPressed: () {
            Navigator.pop(context); // دي الوظيفة اللي بترجعك للصفحة اللي فاتت
          },
        ),
        backgroundColor:  Color(0xFF137A92), // اللون اللي انت مستخدمه في الصور
      ),
      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              flex: 3,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "assets/images/Almasar-logo 1.png",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 5,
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
                    Text(
                      "أهلاً بك في مؤسسة المسار",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 20),


                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.all( 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context)=> signIn(),),
                          );
                        },

                        child: Text("تسجيل الدخول",


                        ),
                      ),
                    ),

                    SizedBox(height: 15),


                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          padding: EdgeInsets.all( 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

                        ),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>create()));
                        },
                        child: Text("إنشاء حساب"),
                      ),
                    ),
                    SizedBox(height: 10),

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
                      Icon(Icons.notifications_none_rounded, color: Colors.grey, size: 30),
                      Icon(Icons.calendar_month_rounded, color: Colors.grey, size: 30),
                      Icon(Icons.person_outline_rounded, color: Colors.grey, size: 30),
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