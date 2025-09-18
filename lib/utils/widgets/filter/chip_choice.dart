// import 'package:flutter/material.dart';
//
// class ChoiceChipWidget extends StatefulWidget {
//   final List<String> options;
//   const ChoiceChipWidget({super.key,required this.options});
//
//   @override
//   _ChoiceChipWidgetState createState() => _ChoiceChipWidgetState();
// }
//
// class _ChoiceChipWidgetState extends State<ChoiceChipWidget> {
//   // Use a set to keep track of selected indices
//   final Set<int> _selectedIndices = {};
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Wrap(
//       spacing: 10.0,
//       runSpacing: 15.0,
//       children: List<Widget>.generate(
//         Widget.options.length,
//             (int index) {
//           return ChoiceChip(
//             label: Text(options[index]),
//             selected: _selectedIndices.contains(index),
//             onSelected: (bool selected) {
//               setState(() {
//                 if (selected) {
//                   _selectedIndices.add(index);
//                 } else {
//                   _selectedIndices.remove(index);
//                 }
//               });
//             },
//             iconTheme: const IconThemeData(
//               color: Colors.black,
//               size: 20.0,
//             ),
//             selectedColor: Colors.pink[400],
//             backgroundColor: Colors.grey[300],
//             disabledColor: Colors.grey,
//             labelStyle: TextStyle(
//               color: _selectedIndices.contains(index)
//                   ? Colors.white
//                   : Colors.black,
//               fontWeight: FontWeight.bold,
//             ),
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30.0),
//                 side: const BorderSide(color: Colors.transparent)),
//           );
//         },
//       ).toList(),
//     );
//   }
// }
import 'package:flutter/material.dart';

class ChoiceChipWidget extends StatefulWidget {
  final List<String> options;

  const ChoiceChipWidget({super.key, required this.options});

  @override
  _ChoiceChipWidgetState createState() => _ChoiceChipWidgetState();
}

class _ChoiceChipWidgetState extends State<ChoiceChipWidget> {
  final Set<int> _selectedIndices = {};

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10.0,
      runSpacing: 15.0,
      children: List<Widget>.generate(
        widget.options.length,
            (int index) {
          return ChoiceChip(
            label: Text(widget.options[index]),
            selected: _selectedIndices.contains(index),
            onSelected: (bool selected) {
              setState(() {
                if (selected) {
                  _selectedIndices.add(index);
                } else {
                  _selectedIndices.remove(index);
                }
              });
            },
            selectedColor: Colors.pink[400],
            backgroundColor: Colors.grey[300],
            disabledColor: Colors.grey,
            labelStyle: TextStyle(
              color: _selectedIndices.contains(index)
                  ? Colors.white
                  : Colors.black,
              fontWeight: FontWeight.bold,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
              side: const BorderSide(color: Colors.transparent),
            ),
          );
        },
      ).toList(),
    );
  }
}
