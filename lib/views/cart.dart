import 'package:flutter/material.dart';
import 'package:bingung/models/fruit.dart';
import 'package:bingung/utils/utils.dart';

class FruitAppCartView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite'),
        centerTitle: true,
        backgroundColor: Color(0XFF558948),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: <Widget>[
          SizedBox(height: 10.0),
          _buildCartCard(fruits[0], context),
          _buildCartCard(fruits[1], context),
          _buildCartCard(fruits[2], context),
          SizedBox(height: 20.0),
          Center(
            child: Material(
              elevation: 5.0,
              borderRadius: BorderRadius.circular(45.0),
              shadowColor: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30.0,
                  vertical: 12.0,
                ),
               
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCartCard(Fruit fruit, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15.0),
      child: Material(
        elevation: 5.0,
        shadowColor: Colors.white70,
        borderRadius: BorderRadius.circular(5.0),
        child: Container(
          height: 90.0,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.0),
          ),
          child: Row(
            children: <Widget>[
              // Uncomment kalau ada gambar
              // Padding(
              //   padding: const EdgeInsets.all(10.0),
              //   child: Image.asset(
              //     fruit.image,
              //     fit: BoxFit.cover,
              //     height: 80.0,
              //   ),
              // ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        fruit.price,
                        style: TextStyle(
                          fontFamily: Fonts.primaryFont,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 6.0),
                      Text(
                        fruit.name,
                        style: TextStyle(
                          fontFamily: Fonts.primaryFont,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.0,
                          color: Colors.orange,
                        ),
                        overflow: TextOverflow.ellipsis,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
