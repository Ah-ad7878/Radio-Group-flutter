import 'package:flutter/material.dart';

void main() {
  runApp(const TopBar());
}

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "CheckBox",
      debugShowCheckedModeBanner: false,
      home: HomaPage(),
    );
  }
}

class HomaPage extends StatefulWidget {
  const HomaPage({super.key});

  @override
  State<HomaPage> createState() => _HomaPageState();
}

class _HomaPageState extends State<HomaPage> {
  String groupValue = 'original';

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Center(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.only(top: height * 0.09),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4C73FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "Free Download",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 20,
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6),
                          child: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // --- Main Card Container ---
                  Container(
                    width: width > 600 ? 320 : width * 0.85,
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Choose a size",
                          style: TextStyle(
                            color: Colors.blue.shade700,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // --- Option 1: Original ---
                        RadioGroup<String>(
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                          child: Row(
                            children: [
                              Radio(value: "original"),
                              const Text(
                                "Original",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "4967 * 7447",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),

                        RadioGroup<String>(
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                          child: Row(
                            children: [
                              Radio(value: "Large"),
                              const Text(
                                "Large",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "2340 * 3440",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),

                        RadioGroup<String>(
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                          child: Row(
                            children: [
                              Radio(value: "medium"),
                              const Text(
                                "Medium",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "1920 * 1080",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 18),

                        RadioGroup<String>(
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                          child: Row(
                            children: [
                              Radio(value: "small"),
                              const Text(
                                "Small",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "600 * 900",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 18),

                        RadioGroup<String>(
                          groupValue: groupValue,
                          onChanged: (value) {
                            setState(() {
                              groupValue = value!;
                            });
                          },
                          child: Row(
                            children: [
                              Radio(value: "custom"),
                              const Text(
                                "Custom Size",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
