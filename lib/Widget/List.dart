import 'package:flutter/material.dart';
import 'package:pertemuan6/Model/Semesta.dart';
import 'package:pertemuan6/Screen/detail_page.dart';

Widget TampilList(){
  Semesta planet = Semesta();

  return ListView.builder(
    itemCount: planet.data.length,
    itemBuilder: (context, index) {
      var data = planet.data[index];
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
        child: ListTile(
          onTap: () {
            Navigator.push(
              context, MaterialPageRoute(
                builder: (context) => DetailHalaman(
                  planet: data['planet']!, 
                  image: data['image']!,
                  description: data['description']!,
                ),
              )
            );
          },
          leading: Image.asset(
            data['image'] ?? "", 
            width: 100, 
            fit: BoxFit.cover,
          ),
          title: Text(data['planet']),
        ),
      );
    },
  );
}