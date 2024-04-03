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
    //debugPaintSizeEnabled = true;
    return Container( 
      color: Colors.teal, // TODO(you): Fix this color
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
  }

  _makeCircularButton({required Widget child, required Color backgroundColor}){
     return ElevatedButton(
            onPressed: () {}, 
            // TODO(you): Fill this in per assignment spec
            child: child, 
          );
  }

  _makeWideButton({required Widget child, required Color backgroundColor}){
    // TODO(you): Fill this in per assignment spec
  }



}