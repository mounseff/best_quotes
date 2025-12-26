import 'package:best_quotes/widgets/card.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: Quotes(),
    );
  }
}

class Quotes extends StatefulWidget {
  const Quotes({super.key});

  @override
  State<Quotes> createState() => _QuotesState();
}

class BestQuotes {
  String title;
  String author;

  BestQuotes({required this.author, required this.title});
}

class _QuotesState extends State<Quotes> {
  List AllQuotes = [
    BestQuotes(author: "Ali Hassan", title: "رايق من نوعة فاخر 🔥"),
    BestQuotes(
      author: "Ali 7assan",
      title: "العقل السليم في البعد عن الحريم 😂",
    ),
    BestQuotes(
      author: "Ali Elrayek",
      title: "كُتر التفكير فى الى ضااااع هيعمل لك فى دماغك صادااااع  😉 ",
    ),
    BestQuotes(
      author: "ELRAYEK",
      title: "فرح نفسك بنفسك ومتستناش حاجة حلوة من حد  ✋ ",
    ),
  ];
  delete(int i) {
    setState(() {
      AllQuotes.removeAt(i);
    });
  }

addNewQuote() {
    setState(() {
AllQuotes.add(
      BestQuotes(title: mycontroller.text, author: mycontroller1.text),
    );

    });
  }

final mycontroller = TextEditingController();
final mycontroller1 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                padding: EdgeInsets.all(11),
                child: Column(
                  children: [
                    TextField(
                      controller: mycontroller,
                      decoration: InputDecoration(
                        labelText: 'Quote Title',
                        labelStyle: TextStyle(fontSize: 17),
                      ),
                      maxLength: 20,
                    ),
                    TextField(
                      controller: mycontroller1,
                      decoration: InputDecoration(
                        labelText: 'Quote Author',
                        labelStyle: TextStyle(fontSize: 17),
                      ),
                      maxLength: 20,
                    ),
                    SizedBox(height: 11),
                    ElevatedButton(onPressed: () {
                      if (mycontroller.text.isNotEmpty && mycontroller1.text.isNotEmpty) {
                    setState(() {
                            addNewQuote();
                            Navigator.pop(context);
                            mycontroller.clear();
                            mycontroller1.clear();
                          });
                      }
                    }, child: Text('Add Quote')),
                  ],
                ),
              );
            },
            // ,isScrollControlled: true,
          );
        },
        backgroundColor: Colors.blue,
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 69, 125),
        title: Text(
          'Quotes App',
          style: TextStyle(
            fontSize: 29,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: AllQuotes.map(
            (item) => Cards(
              mytitle: item.title,
              myperson: item.author,
              delete: delete,
              i: AllQuotes.indexOf(item),
            ),
          ).toList(),
        ),
      ),
    );
  }
}
