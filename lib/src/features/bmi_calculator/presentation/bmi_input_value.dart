import 'package:flutter/material.dart';


class BmiInputValuesGetter extends StatefulWidget {
  final ValueChanged<int>? onValueChanged;

  const BmiInputValuesGetter({
    required this.onValueChanged,
    super.key,
  });

  @override
  State<BmiInputValuesGetter> createState() => _BmiInputValuesGetterState();
}

class _BmiInputValuesGetterState extends State<BmiInputValuesGetter> {
  final TextEditingController _textController = TextEditingController();
  String _displayContent = "Enter Text";

  @override
  void dispose() {
    _textController.dispose(); // ✅ important
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
          keyboardType:TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Enter the text',
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white54),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {
              print("button clicked");
             final values = _textController.text;
             final numValue = int.tryParse(values);
             print("$numValue ,$values,numValue");
             if(numValue != null){
               widget.onValueChanged?.call(numValue);
             }else{
               print("invalid type value");
             }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
