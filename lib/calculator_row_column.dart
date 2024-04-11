import 'package:flutter/material.dart';

class CalculatorRowColumn extends StatelessWidget {
  CalculatorRowColumn({super.key}): _darkGreyBackgroundColor = const Color.fromARGB(255, 51, 51, 51);
  final Color _darkGreyBackgroundColor;

  final _buttonSpecification = [
    ['AC', Icons.exposure, '%', '➗'],
    [7, 8, 9, 'x'],
    [4, 5, 6, '-'],
    [1, 2, 3, '+'],
    [0, '.', '=']
  ];

  @override
  Widget build(BuildContext context) {

    // final screenSize = MediaQuery.of(context).size;

    // debugPaintSizeEnabled = true;
    return Container( 
      color: Colors.black26, // TODO(you): Fix this color
      width: 550,
      height: 900,
      child: Column(
          children: [
            Container(
              height: 50,
            ),
            _makeNumberDisplay(),
            _makeInputUIFromData(),
          ],
        ),
    );
  //   return MaterialApp(
  //   home: Scaffold(
  //     backgroundColor: Colors.black,
  //     body: Center(
  //       child: _makeCircularButton(backgroundColor: _darkGreyBackgroundColor),
  //     ),
  //   ),
  // );
  }

  _makeNumberDisplay(){
    return const Align(
      alignment: Alignment.centerRight, 
      child: Text("42", style: TextStyle(fontSize: 64, color: Colors.white),)
    );
  }

  _makeInputUIFromData(){
    return Column(
        children: _makeButtonRows()
      );
  }

  _makeButtonRows(){
    // TODO(you): Generate a list of rows of buttons using _buttonSpecification.
    return Container(
      color: Colors.black26,
      child: Column(
          children: [
            _makeNumberDisplay(),
          ],
        ),
    );
  }

  Widget _makeButtonFromSpecificationEntry(entry){
    final rightColumnSymbols = ['➗', 'x', '-', '+', '='];

    if (entry is int){ // TODO(you): handle case where the entry is an int

    } else if ( ... ){ // TODO(you): handle case where the entry is an IconData

    } else if ( ... ){ // TODO(you): handle case where the entry is a String

    } else { // This should never be used, but makes sure we always return a widget, even if our _buttonSpecification includes something we didn't anticipate
      return const Placeholder();
    }
  }


  _makeExpandedButton(ElevatedButton button, int flex){
    // TODO(you): Fill this in per assignment spec
    return Expanded(
      flex: flex,
      child: Center(
        child: Container(
          child: button,
        ),
      ),
    );
  }

  makeCircularButton({required Widget child, required Color backgroundColor}){
     return ElevatedButton(
            onPressed: () {}, 
            // TODO(you): Fill this in per assignment spec
            child: Center(
              child: child
              // child: const Text("1", style: TextStyle(fontSize: 16, color: Colors.white),),
            ), 

            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              alignment: Alignment.center,
              shape: const CircleBorder(),
              padding: EdgeInsets.all(35),
              
            ),

            // fix the width and height
          );
  }

  _makeWideButton({required Widget child, required Color backgroundColor}){
    // TODO(you): Fill this in per assignment spec
  }
}