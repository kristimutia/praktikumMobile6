import 'package:flutter/material.dart';
import 'package:pertemuan6/Model/Semesta.dart';

Widget TampilGrid(){
  Semesta planet = Semesta();

  return GridView.builder(
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2
    ),
    itemBuilder: (context, index) {
      var data = planet.data[index];
      return Card(
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                data['image'], 
                fit: BoxFit.cover,
              ),
            ),
            Text(data['planet'])
          ],
        ),
      );
    },
  );
}