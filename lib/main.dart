import 'package:flutter/material.dart';

void main() {
  runApp(BasketballApp());
}

class BasketballApp extends StatefulWidget {
  @override
  State<BasketballApp> createState() => _BasketballAppState();
}

class _BasketballAppState extends State<BasketballApp> {
  // sizebox() بيدي قيمة ثابته تفصل بين اتنين widget
  int teamA = 0, teamB = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: const Text(
            "Points Counter",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        body: Column(
          
          
          children: [
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text("Team A", style: TextStyle(fontSize: 42)),
                      Text('$teamA', style: TextStyle(fontSize: 100)),
                      MaterialButton(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onPressed: () {
                         
                          setState(() {
                            teamA++;
                          });
                        },
                        child: const Text("Add 1 point"),
                      ),
                      const SizedBox(height: 20),
                      MaterialButton(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onPressed: () {
                         setState(() {
                            teamA +=2;
                         });
                        },
                        child: const Text("Add 2 point"),
                      ),
                      const SizedBox(height: 20),
                      MaterialButton(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onPressed: () {
                         setState(() {
                            teamA +=3;
                         });
                        },
                        child: const Text("Add 3 point"),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 500,
                  ),
                  const VerticalDivider(
                    width: 20,
                    thickness: 2,
                    indent: 30,
                    endIndent: 20,
                    color: Colors.black,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Team B", style: TextStyle(fontSize: 42)),
                      Text('$teamB', style: TextStyle(fontSize: 100)),
                      MaterialButton(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onPressed: () {
                         setState(() {
                            teamB++;
                         });
                        },
                        child: const Text("Add 1 point"),
                      ),
                      const SizedBox(height: 20),
                      MaterialButton(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onPressed: () {
                         setState(() {
                            teamB +=2;
                         });
                        },
                        child: const Text("Add 2 point"),
                      ),
                      const SizedBox(height: 20),
                      MaterialButton(
                        color: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        onPressed: () {
                          setState(() {
                            teamB +=3;
                          });
                        },
                        child: const Text("Add 3 point"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            MaterialButton(
              color: Colors.orange,
              onPressed: () {
               setState(() {
                  teamA = 0;
                teamB = 0;
               });
              },
              child: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}
