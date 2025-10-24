import 'package:flutter/material.dart';
import '../models/onboard_model.dart';
import 'home_screen.dart';

class OnboardPage extends StatefulWidget {
  @override
  State<OnboardPage> createState() => _OnboardPageState();
}

class _OnboardPageState extends State<OnboardPage> {
  int currentIndex = 0;
  late PageController _controller;

  final List<OnboardModel> _pages = [
    OnboardModel(
      image: 'assets/images/time.png',
      title: 'Easy Time Management',
      description:
      'With management based on priority and daily tasks, it gives you convenience in managing and determining the tasks that must be done first.',
    ),
    OnboardModel(
      image: 'assets/images/chart.png',
      title: 'Increase Work Effectiveness',
      description:
      'Time management and delegation of more important tasks will give job statistics better and always improve.',
    ),
    OnboardModel(
      image: 'assets/images/notification.png',
      title: 'Reminder Notification',
      description:
      'This application provides reminders so you don’t forget tasks according to your time setup.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentIndex < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        onPageChanged: (index) => setState(() => currentIndex = index),
        itemCount: _pages.length,
        itemBuilder: (_, index) {
          final page = _pages[index];
          return Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(page.image, height: 250),
                const SizedBox(height: 30),
                Text(page.title,
                    style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                Text(page.description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                        (dotIndex) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: currentIndex == dotIndex ? 12 : 8,
                      height: currentIndex == dotIndex ? 12 : 8,
                      decoration: BoxDecoration(
                        color: currentIndex == dotIndex
                            ? Colors.blue
                            : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: nextPage,
                  child: Text(
                      currentIndex == _pages.length - 1 ? 'Get Started' : 'Next'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
