import 'package:flutter/material.dart';

class bmi extends StatefulWidget {
  const bmi({super.key});

  @override
  State<bmi> createState() => _bmiState();
}

class _bmiState extends State<bmi> {

  // ========== Variables declared here

  double height = 1.0;
TextEditingController weightController = TextEditingController();


// =========== Function declared here
AlertDialog Popup(double height , double weight){

  double bmi = weight/(height*height);
  String category = '';

  if(bmi <18.5){
    category = 'Underweight';
  }

  else if (bmi <18.5 && bmi < 25){
    category = 'Normal';
  }

  else if (bmi <25 && bmi < 30){
    category = 'Overweight';
  }
  else if (bmi <30 && bmi < 35){
    category = 'Obessed';
  }

  else if (bmi <35){
    category = 'Extremly obese';
  }

  return AlertDialog(
    title: Text('Your BMI'),
    content: Container(
      height:  200 ,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center ,
        children: [
          Text('${bmi.toStringAsFixed(2)}'),
          Text(category)
        ],
      ),
    ),
  );
}
///=========== Scaffold start here
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('BMI Calculator') ,
        centerTitle: true ,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.network('https://cdn-icons-png.flaticon.com/512/12639/12639899.png',
              height: 200,
            width: 200,),
            Text('Height (cm)'),
            Text('${height.toStringAsFixed(2)} cm '),
            Slider(
              min: 0.00,
                max: 3.00,
                value: height, onChanged: (heightValue){
              setState(() {
                height = heightValue;
              });
            })

           ,TextField(
             controller: weightController,
             decoration: InputDecoration(
               labelText: 'Weight (KG)',
               hintText: 'Insert Your Weight Truthfully',
               border: OutlineInputBorder()
             ),
           ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed:(){
              
              double weight = double.parse(weightController.text);
              
              showDialog(context: context, builder: (BuildContext context) {
                return Popup(height, weight);
              },);
            } , child: Text('Calculate',style: TextStyle(color: Colors.blue),),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow
            ),
            )
          ],
        ),
      ) ,
    );
  }
}
