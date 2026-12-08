import 'package:flutter/material.dart';
import 'package:note_newsapp/core/theme/colors.dart';

class Onboardscreen extends StatefulWidget {
  const Onboardscreen({super.key});

  @override
  State<Onboardscreen> createState() => _OnboardscreenState();
}

class _OnboardscreenState extends State<Onboardscreen> {
  final PageController controller = PageController();

  int currentIndex = 0;

  final List<Map<String, dynamic>> pages = [
    {
      'icon': Icons.note_alt_outlined,
      'title': 'Organize Your Notes',
      'description':
          'Create, edit and organize your personal notes easily in one place.',
      'color': const Color(0xFFA3A77A),
    },
    {
      'icon': Icons.public_outlined,
      'title': 'Stay Updated',
      'description':
          'Discover the latest world news and stay informed every day.',
      'color': const Color(0xFFC58B62),
    },
    {
      'icon': Icons.dashboard_outlined,
      'title': 'Everything in One Place',
      'description':
          'Manage your notes and explore world news with a simple experience.',
      'color': const Color(0xFF2F3A32),
    },
  ];

  void skipOnboarding() {
    Navigator.pushReplacementNamed(context, 'login');
  }

  void nextPage() {
    if (currentIndex < pages.length - 1) {
      controller.jumpToPage(currentIndex + 1);
    } else {
      skipOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: skipOnboarding,
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final page = pages[index];
                    final Color pageColor = page['color'];

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 230,
                          width: 230,
                          decoration: BoxDecoration(
                            color: pageColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(60),
                          ),
                          child: Icon(
                            page['icon'],
                            size: 110,
                            color: pageColor,
                          ),
                        ),

                        const SizedBox(height: 55),

                        Text(
                          page['title'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: 18),

                        Text(
                          page['description'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.7,
                            color: Color(0xFF77776B),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(pages.length, (index) {
                  final isActive = currentIndex == index;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: isActive ? 25 : 8,
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    currentIndex == pages.length - 1
                        ? 'Get Started'
                        : 'Continue',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
