import 'package:flutter/material.dart';

class RatingBar extends StatelessWidget {
  final int starCount;
  final double rating;
  final Color color;

  const RatingBar({
    Key? key,
    this.starCount = 5,
    this.rating = 0.0,
    this.color = Colors.orangeAccent,
  }) : super(key: key);

  Widget _buildStars(BuildContext context, int index) {
    IconData iconData;
    Color iconColor = color;

    if (index >= rating) {
      // kosong
      iconData = Icons.star_border;
      iconColor = color.withOpacity(0.6);
    } else if (index > rating - 1 && index < rating) {
      // setengah
      iconData = Icons.star_half;
    } else {
      // penuh
      iconData = Icons.star;
    }

    return Icon(iconData, size: 23.0, color: iconColor);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(starCount, (i) => _buildStars(context, i)),
    );
  }
}
