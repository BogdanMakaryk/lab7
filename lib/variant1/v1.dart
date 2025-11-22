import 'package:flutter/material.dart';

class V1 extends StatefulWidget {
  const V1({super.key});

  @override
  State<V1> createState() => _V1State();
}

class _V1State extends State<V1> {
  double _width = 100;
  double _height = 100;
  double _radius = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        const SizedBox(height: 20),

        Text("Width: ${_width.toStringAsFixed(2)}"),
        Slider(
          value: _width,
          min: 50,
          max: 300,
          onChanged: (value) {
            setState(() => _width = value);
          },
        ),

        Text("Height: ${_height.toStringAsFixed(2)}"),
        Slider(
          value: _height,
          min: 50,
          max: 300,
          onChanged: (value) {
            setState(() => _height = value);
          },
        ),

        Text("Radius: ${_radius.toStringAsFixed(2)}"),
        Slider(
          value: _radius,
          min: 0,
          max: 150,
          onChanged: (value) {
            setState(() => _radius = value);
          },
        ),

        const SizedBox(height: 20),

        Container(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(_radius),
            ),
          ),
        ),
      ],
    );
  }
}
