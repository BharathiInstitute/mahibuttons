import 'package:flutter/material.dart';
import 'buttons/gpt_omoni_button.dart';
import 'buttons/save_button.dart';
import 'buttons/hover_button.dart';
import 'buttons/quick_button.dart';
import 'buttons/click_button.dart';
import 'buttons/arrow_button.dart';
import 'buttons/glitch_button.dart';
import 'buttons/social_media_button.dart'; // Reference for SocialMediaButtonBar
import 'buttons/pull_button.dart'; // Reference for PillButton
import 'buttons/payment_button.dart'; // Reference for PaymentButton

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('First Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(10, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => SecondScreen(buttonIndex: index + 1),
                    ),
                  );
                },
                child: Text('Button ${index + 1}'),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  final int buttonIndex;
  const SecondScreen({super.key, required this.buttonIndex});

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (buttonIndex == 1) {
      content = const SaveButton();
    } else if (buttonIndex == 2) {
      content = const GptOmniButton();
    } else if (buttonIndex == 3) {
      content = const FancyButton();
    } else if (buttonIndex == 4) {
      content = const PaymentButton(); // Show PaymentButton for Button 4
    } else if (buttonIndex == 5) {
      content = const QuickButton();
    } else if (buttonIndex == 6) {
      content = const ClickButton(text: 'click me');
    } else if (buttonIndex == 7) {
      content = const ArrowButton();
    } else if (buttonIndex == 8) {
      content = const GlitchButton();
    } else if (buttonIndex == 9) {
      content = const SocialMediaButtonBar();
    } else if (buttonIndex == 10) {
      content = const PillButton(text: 'Pill Button');
    } else {
      content = ElevatedButton(
        onPressed: () {},
        child: Text('Button ${buttonIndex}'),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Center(child: content),
    );
  }
}
