import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'dart:async';

class RateScreen extends StatefulWidget {
  const RateScreen({super.key});

  @override
  State<RateScreen> createState() => _RateScreenState();
}

class _RateScreenState extends State<RateScreen> {
  double rating = 0.0;
  int starCount = 5;

  StateMachineController? controller;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  SMITrigger? trigNeutral;
  Artboard? _artboard;

  /// Método para reiniciar el controlador
  Future<void> _restartControllerAndTrigger(int? triggerNumber) async {
    if (_artboard == null) return;
    // Remueve el controlador actual
    if (controller != null) {
      _artboard!.removeController(controller!);
    }
    // Crea un nuevo controlador
    controller =
        StateMachineController.fromArtboard(_artboard!, "Login Machine");
    // Asigna el controlador al artboard nuevamente
    if (controller != null) {
      _artboard!.addController(controller!);
      trigSuccess = controller!.findSMI<SMITrigger>('trigSuccess');
      trigFail = controller!.findSMI<SMITrigger>('trigFail');
      trigNeutral = controller!.findSMI<SMITrigger>('trigNeutral');
    }
    // Espera un momento para asegurar que el controlador se haya reiniciado
    await Future.delayed(const Duration(milliseconds: 50));
    // Dispara el trigger correspondiente de acuerdo al número recibido
    if (triggerNumber == 0) {
      trigFail?.fire();
    } else if (triggerNumber == 1) {
      trigNeutral?.fire();
    } else if (triggerNumber == 2) {
      trigSuccess?.fire();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              // La animacion y el texto
              children: [
                SizedBox(
                  width: size.width,
                  height: 200,
                  child: RiveAnimation.asset(
                    'assets/animated_login_character.riv',
                    stateMachines: const ["Login Machine"],
                    onInit: (artboard) {
                      _artboard = artboard;
                      controller = StateMachineController.fromArtboard(
                        artboard,
                        "Login Machine",
                      );
                      // Asigna el controlador al artboard
                      if (controller == null) return;
                      artboard.addController(controller!);
                      trigSuccess =
                          controller!.findSMI<SMITrigger>('trigSuccess');
                      trigFail = controller!.findSMI<SMITrigger>('trigFail');
                      trigNeutral =
                          controller!.findSMI<SMITrigger>('trigNeutral');
                    },
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Enjoying Sounter?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'With how many stars do you rate your experience?\nTap a star to rate',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w100,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: StarRating(
                    size: 50.0,
                    rating: rating,
                    color: Colors.amber,
                    borderColor: Colors.grey,
                    allowHalfRating: false,
                    starCount: starCount,
                    // Callback para cuando se selecciona alguna estrella
                    onRatingChanged: (newRating) async {
                      setState(() {
                        rating = newRating;
                      });

                      // Asigna un número de trigger según calificación
                      int? triggerNumber;
                      if (rating >= 4) {
                        triggerNumber = 2; // success
                      } else if (rating <= 2) {
                        triggerNumber = 0; // fail
                      } else {
                        triggerNumber = 1; // neutral
                      }
                      // Llama al metodo para reiniciar el controlador enviando el numero de trigger asignado
                      await _restartControllerAndTrigger(triggerNumber);
                    },
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: size.width * 0.8,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurpleAccent,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Rate Now',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: size.width * 0.8,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'NO THANKS!',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.deepPurpleAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
