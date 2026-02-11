import 'package:flutter/material.dart';
import 'package:flutter_day_3/src/features/bmi_calculator/presentation/bmi_input_value.dart';


class AppBodyWidget extends StatefulWidget {
  const AppBodyWidget({super.key});

  @override
  State<AppBodyWidget> createState() => _AppBodyWidgetState();
}

class _AppBodyWidgetState extends State<AppBodyWidget> {
  int _weight = 0;
  int _height = 0;
  String _gender = "";
  String _result = "";


  void _setWeight(int weight){
    print("$weight, weights");
    setState(() {
_weight = weight;
    });
  }

  void _setHeight(int height){
    print("$_weight, weights");
    setState(() {
      _height = height;
    });
  }

  void _setGender(String value){
    setState(() {
      _gender = value;
    });
  }

  String getBmiCategory(double bmi, String gender) {
    if (bmi == 0) return "Invalid";

    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi < 25) {
      return "Normal";
    } else if (bmi < 30) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }


  void _calculateBmi(int weight, int heightCm, String gender) {
    final heightInMeters = heightCm / 100;
    final bmi = weight / (heightInMeters * heightInMeters);

    final result = getBmiCategory(bmi, gender);
    setState(() {
      _result = result;
    });
    print("BMI CALCULATION: ${bmi.toStringAsFixed(2)},${result}");
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          SizedBox(height: 50,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 130.0,
                height: 130.0,
                child: Card(
                  elevation: 4.0,
                  color: Colors.black38,
                  child:InkWell(
                    onTap: () {
                      print("male card is clcied");
                      _setGender("Male");
                    },

                  child:  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(child: Text("Male")),
                  ) ,
                  ),
                ),
              ),
              SizedBox(
                width: 130.0,
                height: 130.0,
                child: Card(
                  elevation: 4.0,
                  color: Colors.black38,
                  child:InkWell(
                    onTap: () {
                      print("Female card is clcied");
                      _setGender("Female");
                    },
                  child:  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(child: Text("Female")),
                  ) ,
                  ),
                ),
              ),

            ],
          ),
          SizedBox(height: 30.0,),
          SizedBox(
            width: 400.0,
            height: 120.0,
            child: Card(
              elevation: 4,
              color: Colors.black38,
              child: BmiInputValuesGetter(onValueChanged: _setWeight,),
            ) ,
          ),
          SizedBox(height: 20.0,),
          SizedBox(
            width: 400.0,
            height: 120.0,
            child: Card(
              elevation: 4,
              color: Colors.black38,
              child: BmiInputValuesGetter(onValueChanged: _setHeight,),
            ) ,
          ),
          SizedBox(
            height: 30.0,
          ),
          SizedBox(
            width: 500.0,
            height: 180.0,
            child: Card(
              elevation: 4,
              color: Colors.black38,
              child: Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text("Weight :  $_weight"),
                            SizedBox(height: 20.0,),
                            Text("height :  $_height"),
                            SizedBox(height: 20.0,),
                            Text("Gender : $_gender"),
                          ],
                        ),
                        ElevatedButton(onPressed: (){
                          _calculateBmi(_weight,_height,_gender);
                        }, child: Text("Calculate"))

                      ],
                    ),

            ),
          ),


          ),
          if(_result.isNotEmpty) Text(_result,style: TextStyle(fontSize: 30.0),),

        ],
      ),
    );
  }
}
