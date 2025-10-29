import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating/flutter_rating.dart';

class RateScreen extends StatefulWidget {
  const RateScreen({super.key});
  @override
  _RateScreenState createState() => _RateScreenState();
}

class _RateScreenState extends State<RateScreen> {
  double rating = 0.0;
  int starCount = 5;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              // Animación Rive
              SizedBox(
                width: size.width,
                height: 200,
                child:
                    RiveAnimation.asset('assets/animated_login_character.riv'),
              ),
              const SizedBox(height: 10),
              SizedBox(
                child: Text(
                  'Enjoying Sounter?',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),
              SizedBox(
                child: Text(
                  'With how many stars do you rate your experience?',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w100,
                      color: Colors.grey),
                ),
              ),

              SizedBox(
                child: Text(
                  'Tap a star to rate',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w100,
                      color: Colors.grey),
                ),
              ),

              const SizedBox(height: 10),
              // Stars
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Center(
                    child: StarRating(
                      size: 50.0,
                      rating: rating,
                      color: Colors.amber,
                      borderColor: Colors.grey,
                      allowHalfRating: true,
                      starCount: starCount,
                      onRatingChanged: (rating) => setState(() {
                        this.rating = rating;
                      }),
                    ),
                  ),
                ],
              ),

              // Rate Now Button
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Acción al presionar el botón
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: EdgeInsets.symmetric(horizontal: 150, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Rate Now',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
