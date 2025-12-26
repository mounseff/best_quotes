import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Cards extends StatelessWidget {
  String mytitle;
  String myperson;
  Function delete;
  int i;
  Cards({required this.mytitle, required this.myperson, required this.delete, required this.i, super.key});
  @override
  Widget build(BuildContext context) {

    return Card(
      margin: EdgeInsets.all(11),
      color: Colors.blueAccent,

      child: Container(
        padding: EdgeInsets.all(11),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              mytitle,
              style: TextStyle(fontSize: 27, color: Colors.white),
              textDirection: TextDirection.rtl,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {delete(i);},
                  icon: Icon(Icons.delete),
                  color: Colors.white,
                ),

                Text(
                  myperson,
                  style: TextStyle(fontSize: 17, color: Colors.white),
                  textDirection: TextDirection.rtl,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
