import 'package:flutter/material.dart';

main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Profile", style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ), //leading icon button
        ), //app bar
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: double.infinity, height: 30),
            CircleAvatar(
              radius: 75,
              backgroundImage: NetworkImage(
                "https://i.postimg.cc/k59b1yHH/02d959f24559ddb1e3854b3be35fc68071378596-4.png",
              ),
            ), //circle avatar
            SizedBox(height: 10),
            Text(
              "Sophia Carter",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              "Product Designer",
              style: TextStyle(fontSize: 20, color: Color(0xFF61758A)),
            ),
            Container(
              width: double.infinity,
              height: 300,
              margin: EdgeInsets.only(left: 10, top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Contact",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        margin: EdgeInsets.only(right: 10, top: 10),
                        decoration: BoxDecoration(
                          color: Color(0xFFF0F2F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        // decoration mail
                        child: Icon(Icons.mail_outline_outlined, size: 30),
                      ), //container mail

                      Text(
                        "sophia.carter@email.com",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ), //row mail
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        margin: EdgeInsets.only(right: 10, top: 10),
                        decoration: BoxDecoration(
                          color: Color(0xFFF0F2F5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        // decoration phone
                        child: Icon(Icons.phone, size: 30),
                      ), //container phone

                      Text("+1 (555) 123-4567", style: TextStyle(fontSize: 20)),
                    ],
                  ), //row phone
                ],
              ), //column contact
            ), //container contact
          ],
        ),
        bottomNavigationBar: Container(
          margin: EdgeInsets.only(bottom: 32, left: 20, right: 20),
          child: Builder(
            builder: (context) => ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("We will contact you soon!", style: TextStyle(fontSize: 20)),
                  backgroundColor: Colors.lightBlue,
                  duration: Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF0D80F2),
              minimumSize: Size(double.infinity, 60),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "Contact Me",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            ),
        ), //elevated button
        ), //bottom navigation bar
      ), //scaffold
    ); //material app
  }
}
