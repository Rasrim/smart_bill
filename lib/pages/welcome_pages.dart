import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:smart_bill/pages/login_pages.dart';

class WelcomePage extends StatefulWidget {
  final VoidCallback? onFinished;

  const WelcomePage({super.key, this.onFinished});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<Map<String, String>> welcomeData = [
    {
      'title': 'Hardware Shop Management',
      'description':
          'Manage your shop, track inventory, create bills and grow your business all in one place.',
    },
    {
      'title': 'Smart Inventory Management',
      'description':
          'Manage products, organize categories and keep track of your stock. Never lose sight of your inventory.',
    },
    {
      'title': 'Easy Billing & Sales Tracking',
      'description':
          'Create accurate bills, manage customers and suppliers, and monitor your sales and profits easily.',
    },
  ];

  void nextPage() {
  if (currentPage < 2) {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }
}

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF075C50),
              Color(0xFF003D36),
              Color(0xFF001F1C),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.75,
              margin: const EdgeInsets.symmetric(horizontal: 18),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 65),

                  // SmartBill Logo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 58,
                        height: 45,
                        child: Stack(
                          children: [
                            const Positioned(
                              left: 0,
                              top: 0,
                              child: Icon(
                                Icons.receipt_long_outlined,
                                size: 43,
                                color: Color(0xFF071F50),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 3,
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF00BFA5),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 3),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 29,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -1.2,
                          ),
                          children: [
                            TextSpan(
                              text: 'Smart',
                              style: TextStyle(
                                color: Color(0xFF071F50),
                              ),
                            ),
                            TextSpan(
                              text: 'Bill',
                              style: TextStyle(
                                color: Color(0xFF00BFA5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Subtitle
                  const Text(
                    'Hardware Shop Management',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF555555),
                    ),
                  ),

                  // Welcome page content
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: welcomeData.length,
                      onPageChanged: (index) {
                        setState(() {
                          currentPage = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            child: Text(
                              welcomeData[index]['description']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF555555),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Three pagination dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? Colors.black87
                              : Colors.black26,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Get Started Button
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00B494),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
