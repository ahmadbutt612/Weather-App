

import 'package:flutter/material.dart';


class AdditionalInfoCard extends StatelessWidget {
  final IconData icon;
  final String str;
  final String val;
  const AdditionalInfoCard(
    {super.key,
    required this.icon,
    required this.str,
    required this.val,
    });
  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.sizeOf(context);
    final double widthFactor=size.width/411.42857142857144;
    final double heightFactor=size.height/891.4285714285714;
    //final double diagonalLength = sqrt(pow(size.width, 2) + pow(size.height, 2));
    //final double widthFactor=diagonalLength/981.7934443389499;
    return SizedBox(
      width: 120*widthFactor,
      child: Card(
        color: const Color.fromARGB(199, 46, 45, 45),
        elevation: 30,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(120)),
        child: Padding(
          padding: EdgeInsets.all(10.0*widthFactor),
          child: Column(
            children: [
              Icon(icon, size: 36*widthFactor),
              SizedBox(height: 5*heightFactor),
              Text(str, style: TextStyle(fontSize: 12*widthFactor)),
              SizedBox(height: 3*heightFactor),
              Text(
                val,
                style: TextStyle(fontSize: 16*widthFactor, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}