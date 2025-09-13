import 'package:assignment_4_screen/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class MixerPlanScreen extends StatefulWidget {
  const MixerPlanScreen({super.key});
  static const Color kAccent = Color(0xFF5E1053);
  static const Color bg = Color.fromRGBO(255, 255, 255, 1);
  static const Color closebutton = Color.fromRGBO(179, 180, 183, 1);
  static const Color fontChip = Color.fromRGBO(110, 111, 115, 1);
  static const Color mixerFont = Color.fromRGBO(34, 36, 43, 1);
  static const Color alltheabove = Color.fromRGBO(68, 70, 75, 1);

  @override
  State<MixerPlanScreen> createState() => _MixerPlanScreenState();
}

class _MixerPlanScreenState extends State<MixerPlanScreen> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    // int selectedIndex = 0;
    SystemChrome.setSystemUIOverlayStyle(
      selectedIndex == 0
          ? SystemUiOverlayStyle(
              statusBarColor: Color.fromARGB(255, 243, 213, 239),
              statusBarBrightness: Brightness.light,
              statusBarIconBrightness: Brightness.dark,
            )
          : SystemUiOverlayStyle(
              statusBarColor: Color.fromRGBO(245, 229, 208, 1),
              statusBarBrightness: Brightness.light,
              statusBarIconBrightness: Brightness.dark,
            ),
    );

    return Scaffold(
      backgroundColor: MixerPlanScreen.bg,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 243, 213, 239),
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: selectedIndex == 0
                  ? [Color.fromARGB(255, 210, 171, 205), MixerPlanScreen.bg]
                  : [Color.fromRGBO(245, 229, 208, 1), MixerPlanScreen.bg],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        title: Text(
          'Mixer',
          style: GoogleFonts.onest(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            icon: Icon(Icons.close, color: MixerPlanScreen.closebutton, size: 20),
          ),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 16),
            child: Text(
              'Level Up Your Mixer Experience',
              style: GoogleFonts.manrope(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: selectedIndex == 0
                    ? MixerPlanScreen.kAccent
                    : Color.fromRGBO(91, 55, 0, 1),
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //select a plan text
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9.0,
                  // vertical: 16,
                ),
                child: Text(
                  'Select a plan',
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: MixerPlanScreen.fontChip,
                  ),
                  textAlign: TextAlign.start,
                ),
              ),

              //Container side by side with amount
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: (){
                          setState(() {
                            selectedIndex=0;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: MixerPlanScreen.bg,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selectedIndex == 0
                                  ? Color.fromRGBO(179, 1, 66, 0.31)
                                  : Color.fromRGBO(239, 239, 239, 1),
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Mixer',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: MixerPlanScreen.mixerFont,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Image.asset(
                                      'lib/assets/plannerpage/mixer.png',
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$24.99',
                                  style: GoogleFonts.inter(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: MixerPlanScreen.kAccent,
                                  ),
                                ),
                                            
                                SizedBox(height: 30),
                                Text(
                                  'All of the above',
                                  style: GoogleFonts.manrope(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: MixerPlanScreen.alltheabove,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: GestureDetector(
                        onTap: (){
                          setState(() {
                            selectedIndex=1;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: MixerPlanScreen.bg,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selectedIndex == 1
                                  ? Color.fromRGBO(255, 229, 190, 1)
                                  : Color.fromRGBO(239, 239, 239, 1),
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Mixer VIP',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: MixerPlanScreen.mixerFont,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Image.asset(
                                      'lib/assets/plannerpage/mixer2.png',
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$99.99',
                                  style: GoogleFonts.inter(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromRGBO(161, 96, 0, 1),
                                  ),
                                ),
                                            
                                SizedBox(height: 8),
                                Text(
                                  'Mixer + VIP seating,',
                                  style: GoogleFonts.manrope(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: MixerPlanScreen.alltheabove,
                                  ),
                                ),
                                Text(
                                  'food & beverages',
                                  style: GoogleFonts.manrope(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                    color: MixerPlanScreen.alltheabove,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              //container border with in between border
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 16,
                ),
                child: Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Main Container
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: selectedIndex == 0
                                ? Color.fromRGBO(179, 1, 66, 0.31)
                                : Color.fromRGBO(255, 229, 190, 1),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: selectedIndex == 0
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  FeatureItem(text: "Unlimited Likes"),
                                  FeatureItem(text: "See who liked you"),
                                  FeatureItem(
                                    text: "Find people with wide range",
                                  ),
                                  FeatureItem(text: "Access to events"),
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  FeatureItemSec(text: "Unlimited Likes"),
                                  FeatureItemSec(text: "See who liked you"),
                                  FeatureItemSec(
                                    text: "Find people with wide range",
                                  ),
                                  FeatureItemSec(text: "Access to events"),
                                  FeatureItemSec(
                                    text: "VIP seating, food & beverages",
                                  ),
                                ],
                              ),
                      ),

                      // Overlapping Label
                      Positioned(
                        top: -12,
                        left: 0,
                        right: 0,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: selectedIndex == 0
                                    ? Color.fromRGBO(179, 1, 66, 0.31)
                                    : Color.fromRGBO(255, 229, 190, 1),
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Included with Mixer VIP",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color.fromRGBO(80, 82, 84, 1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          //bottom
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 16),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: selectedIndex == 0
                          ? [
                              Color.fromRGBO(136, 0, 120, 1),
                              Color.fromRGBO(229, 0, 4, 1),
                            ]
                          : [
                              Color.fromRGBO(213, 147, 49, 1),
                              Color.fromRGBO(169, 111, 24, 1),
                            ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('lib/assets/plannerpage/background.png'),
                        SizedBox(width: 4),
                        Text(
                          selectedIndex == 0
                              ? 'Continue – \$24.99 total'
                              : 'Continue – \$99.99 total',
                          style: GoogleFonts.manrope(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  'By continuing, you agree to be charged, with auto-renewal until canceled in App Store settings, under Mixer’s Terms.',
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w300,
                    fontSize: 10,
                    color: Color.fromRGBO(110, 111, 115, 1),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final String text;
  const FeatureItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(Icons.check, color: Color.fromRGBO(94, 16, 83, 1), size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: Color.fromRGBO(68, 70, 75, 1),
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureItemSec extends StatelessWidget {
  final String text;
  const FeatureItemSec({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(Icons.check, color: Color.fromRGBO(187, 111, 0, 1), size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: GoogleFonts.manrope(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: Color.fromRGBO(68, 70, 75, 1),
            ),
          ),
        ],
      ),
    );
  }
}
