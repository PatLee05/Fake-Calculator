import 'package:flutter/material.dart';

class CalculatorRowColumn extends StatelessWidget {
  CalculatorRowColumn({super.key}): _darkGreyBackgroundColor = const Color.fromARGB(255, 51, 51, 51);
  final Color _darkGreyBackgroundColor;

  final _buttonSpecification = [
    ['AC', Icons.exposure, '%', '÷'],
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
        color: Colors.black, // TODO(you): Fix this color
        width: 550,
        height: 900,
          child: Column(
              children: [
                Container(
                  height: 125,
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
        child: Text(
          '42', 
          style: TextStyle(
            fontSize: 64,
            color: Colors.white,
          ),
          semanticsLabel: 'Number Display: 42',
        )
      );
  }

  _makeInputUIFromData(){
    return Column(
      children: _buttonSpecification.map<Widget>((buttonRow) {
        return SizedBox(
          height: 85,
          child: Row(
              children: buttonRow.map<Widget>((element) {
                return _makeButtonFromSpecificationEntry(element);
              }).toList(),
            ),
        );
      }).toList(),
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
    final rightColumnSymbols = ['÷', 'x', '-', '+', '='];

    if (entry is int){ // TODO(you): handle case where the entry is an int
      if (entry == 0) {
        return _makeExpandedButton(
          // child:
          _makeWideButton(
              child: Text(
                "${entry.toString()}",
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                ),
                semanticsLabel: 'zero',
              ), 
            backgroundColor: Color.fromARGB(255, 51, 51, 51),
          ),
          // flex
          2
        );
      } else {
        return _makeExpandedButton(
          _makeCircularButton(
              child: Text(
                "${entry.toString()}",
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                ),
              ),
            backgroundColor: Color.fromARGB(255, 51, 51, 51),
          ),
          1
        );
      }
    } else if ( entry is IconData ){ // TODO(you): handle case where the entry is an IconData
    // this is the plus-minus symbol
      return _makeExpandedButton(
        _makeCircularButton(
          child: Semantics(
            label: 'negate',
            child: Icon(
              entry,
              size: 50,
              color: Colors.black,
            ),
          ),
          backgroundColor: Color.fromARGB(255, 165, 165, 165),
        ),
        1
      );
    } else if ( entry is String ){ // TODO(you): handle case where the entry is a String
      if (rightColumnSymbols.contains(entry)) {
        String readableText = '';
        if (entry == '+') {
          readableText = 'add';
        } else if (entry == '÷') {
          readableText = 'divide';
        } else if (entry == 'x') {
          readableText = 'multiply';
        } else if (entry == '-') {
          readableText = 'subtract';
        } else if (entry == '=') {
          readableText = 'equals';
        }
        
        return _makeExpandedButton(
          _makeCircularButton(
              child: Text(
                "${entry.toString()}",
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                ),
                semanticsLabel: readableText,
              ),
            backgroundColor: Color.fromARGB(255, 214, 129, 0),
          ),
          1
        );

      } else if (entry == ".") {
        return _makeExpandedButton(
          _makeCircularButton(
              child: Text(
                "${entry.toString()}",
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                ),
                semanticsLabel: 'decimal point',
              ),
            backgroundColor: Color.fromARGB(255, 51, 51, 51),
          ),
          1
        );
      } else {
        // This is for "AC" and "%"
        String readableText = '';
        if (entry == 'AC') {
          readableText = 'clear';
        } else if (entry == '%') {
          readableText = 'percent';
        }
        return _makeExpandedButton(
        _makeCircularButton(
            child: Text(
                "${entry.toString()}",
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.black,
                ),
                semanticsLabel: readableText,
              ),
          backgroundColor: Color.fromARGB(255, 165, 165, 165),
        ),
        1
      );
      }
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

  _makeCircularButton({required Widget child, required Color backgroundColor}){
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
              padding: EdgeInsets.all(20),
            ),

            // fix the width and height
          );
  }

  _makeWideButton({required Widget child, required Color backgroundColor}){
    // TODO(you): Fill this in per assignment spec
  //   return ElevatedButton(
  //   onPressed: () {},
  //   child: Align(
  //     alignment: Alignment.centerLeft,
  //     child: child,
  //   ),
  //    style: ElevatedButton.styleFrom(
  //     backgroundColor: backgroundColor,
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(40), 
  //     ),
  //     padding: EdgeInsets.only(left: 30),
  //   ),
  // );
  return ElevatedButton(
    onPressed: () {},
    child: Align(
      alignment: Alignment.centerLeft,
      child: child,
    ),
     style: ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      shape: StadiumBorder(
        side: BorderSide(width: 5),
      ),
      padding: EdgeInsets.only(left: 30),
    ),
  );
  }
}