import 'package:flutter/material.dart';

class HourlyCard extends StatelessWidget {
  final IconData icon;
  final String str;
  final String val;
  const HourlyCard({
    super.key,
    required this.icon,
    required this.str,
    required this.val,
  });
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final double widthFactor = size.width / 411.42857142857144;
    final double heightFactor = size.height / 891.4285714285714;
    //final double diagonalLength = sqrt(pow(size.width, 2) + pow(size.height, 2));
    //final double widthFactor=diagonalLength/981.7934443389499;
    return SizedBox(
      width: 120 * widthFactor,
      //height: 120*heightFactor,
      child: Card(
        color: const Color.fromARGB(199, 46, 45, 45),
        elevation: 30,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20 * widthFactor),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            10 * widthFactor,
            10 * heightFactor,
            10 * widthFactor,
            10 * heightFactor,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    str,
                    style: TextStyle(
                      fontSize: 16 * widthFactor,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 3 * heightFactor),
                FittedBox(fit: BoxFit.scaleDown,child: Icon(icon, size: 32 * widthFactor)),
                SizedBox(height: 5 * heightFactor),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(val, style: TextStyle(fontSize: 12 * widthFactor)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
