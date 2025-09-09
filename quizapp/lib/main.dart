import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: QuizApp());
  }
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});
  @override
  State createState() => _QuizAppState();
}

class _QuizAppState extends State {
  bool isquepage = true;
  int questionIndex = 0;
  int currentIndex = -1;
  int correctAnswer = 0;

  List<Map> allQuostionsList = [
    {
      'Question': 'Who is the Founder of the MicroSoft ?',
      'Options': ['Steve Jobs', 'Elon Musk', 'Bill Gates', 'Lary Page'],
      'correctAns': 2,
    },
    {
      'Question': 'Who is the Founder of the Apple ?',
      'Options': ['Steve Jobs', 'Elon Musk', 'Bill Gates', 'Lary Page'],
      'correctAns': 0,
    },
    {
      'Question': 'Who is the Founder of the  Google ?',
      'Options': ['Steve Jobs', 'Elon Musk', 'Bill Gates', 'Lary Page'],
      'correctAns': 3,
    },
    {
      'Question': 'Who is the Founder of the OpenAI ?',
      'Options': ['Sam Altman', 'Elon Musk', 'Bill Gates', 'Lary Page'],
      'correctAns': 0,
    },
    {
      'Question': 'Who is the Founder of the SpaceX ?',
      'Options': ['Steve Jobs', 'Elon Musk', 'Bill Gates', 'Lary Page'],
      'correctAns': 1,
    }
  ];

  WidgetStateProperty<Color?> checkColor(int index) {
    if (currentIndex != -1) {
      if (index == allQuostionsList[questionIndex]['correctAns']) {
        return WidgetStatePropertyAll(Colors.green);
      } else if (index == currentIndex) {
        return WidgetStatePropertyAll(Colors.red);
      } else {
        return WidgetStatePropertyAll(Colors.white);
      }
    } else {
      return WidgetStatePropertyAll(Colors.white);
    }
  }

 @override
  Widget build(BuildContext context) {
    return page();
  }

  Scaffold page() {
    if (isquepage == true) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            "QuizApp",
            style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        backgroundColor: Colors.black,
        body: Column(
          children: [
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Question: ${questionIndex + 1}/${allQuostionsList.length}",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                )
              ],
            ),
            SizedBox(height: 25),
            SizedBox(
              height: 70,
              width: 300,
              child: Text(
                allQuostionsList[questionIndex]['Question'],
                style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkColor(0)),
                onPressed: () {
                  if (currentIndex == -1) {
                    currentIndex = 0;
                    if (currentIndex ==
                        allQuostionsList[questionIndex]['correctAns']) {
                      correctAnswer++;
                    }
                  }
                  setState(() {});
                },
                child: Text(
                  allQuostionsList[questionIndex]['Options'][0],
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkColor(1)),
                onPressed: () {
                  if (currentIndex == -1) {
                    currentIndex = 1;
                    if (currentIndex ==
                        allQuostionsList[questionIndex]['correctAns']) {
                      correctAnswer++;
                    }
                  }
                  setState(() {});
                },
                child: Text(
                  allQuostionsList[questionIndex]['Options'][1],
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkColor(2)),
                onPressed: () {
                  if (currentIndex == -1) {
                    currentIndex = 2;
                    if (currentIndex ==
                        allQuostionsList[questionIndex]['correctAns']) {
                      correctAnswer++;
                    }
                  }
                  setState(() {});
                },
                child: Text(
                  allQuostionsList[questionIndex]['Options'][2],
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkColor(3)),
                onPressed: () {
                  if (currentIndex == -1) {
                    currentIndex = 3;
                    if (currentIndex ==
                        allQuostionsList[questionIndex]['correctAns']) {
                      correctAnswer++;
                    }
                  }
                  setState(() {});
                },
                child: Text(
                  allQuostionsList[questionIndex]['Options'][3],
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (currentIndex != -1) {
              if (questionIndex < allQuostionsList.length - 1) {
                questionIndex++;
                currentIndex = -1;

                 

                setState(() {});
              }else{
                isquepage = false;
                setState(() {
                  
                });
              }
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Padding(
                    padding: const EdgeInsets.only(left: 80),
                    child: Text(
                      "Plz..select Option First !",
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                    ),
                  ),
                  duration: Duration(seconds: 5),
                  backgroundColor: Colors.blue,
                ),
              );
            }
          },
          backgroundColor: Colors.blue,
          child: Icon(
            Icons.navigate_next_outlined,
            color: Colors.deepOrange,
            size: 50,
          ),
        ),
      );
    } else {
      return Scaffold(
        backgroundColor: const Color.fromARGB(255, 209, 208, 114),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/tropy1.png"),
            Text(
              "Congratulations for completing the Quiz..!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 20),
            Container(
              height: 200,
              width: 250,
              margin: EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Attempted: ${allQuostionsList.length}",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "Incorrect: ${allQuostionsList.length - correctAnswer}",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "Marks: ${correctAnswer * 2}/${allQuostionsList.length * 2}",
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
