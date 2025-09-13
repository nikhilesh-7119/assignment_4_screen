import 'package:assignment_4_screen/screens/mixer_plan_screen.dart';
import 'package:assignment_4_screen/screens/mixer_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const Color kAccent = Color(0xFF5E1053);
  static const Color chip = Color.fromRGBO(248, 248, 248, 1);
  static const Color bg = Color.fromRGBO(255, 255, 255, 1);
  static const Color fontChip = Color.fromRGBO(110, 111, 115, 1);
  static const double diameter = 97;
  static const double overlap = 28;
  static final double step = diameter - overlap;
  static final double totalWidth = diameter + step * 2;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color.fromRGBO(255, 255, 255, 1),
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        title: Text(
          'Mixer',
          style: GoogleFonts.onest(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MixerScreen()),
                  );
                },
                child: SvgPicture.asset(
                  'lib/assets/homepage/flash-circle.svg',
                  width: 24,
                  height: 24,
                  color: kAccent, // optional
                ),
              ),
              SizedBox(width: 18),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MixerPlanScreen()),
                  );
                },
                child: SvgPicture.asset(
                  'lib/assets/homepage/notification.svg',
                  width: 24,
                  height: 24,
                  color: kAccent, // optional
                ),
              ),
              SizedBox(width: 18),
            ],
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 9.0,
                    bottom: 9,
                    left: 16,
                    right: 8,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 249, 245, 248),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 9,
                        horizontal: 16,
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'lib/assets/homepage/Vector.svg',
                            width: 15,
                            height: 13,
                            color: kAccent, // optional
                          ),
                          SizedBox(width: 3),
                          Text(
                            'Filters',
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: kAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 9.0,
                    horizontal: 8,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: chip,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 9,
                        horizontal: 16,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Age',
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: fontChip,
                            ),
                          ),
                          SizedBox(width: 5),
                          Center(
                            child: SvgPicture.asset(
                              'lib/assets/homepage/Icon.svg',
                              width: 3,
                              height: 6,
                              color: fontChip, // optional
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 9.0,
                    horizontal: 8,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: chip,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 9,
                        horizontal: 16,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Height',
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: fontChip,
                            ),
                          ),
                          SizedBox(width: 5),
                          Center(
                            child: SvgPicture.asset(
                              'lib/assets/homepage/Icon.svg',
                              width: 3,
                              height: 6,
                              color: fontChip, // optional
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: 9.0,
                    bottom: 9,
                    left: 8,
                    right: 16,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: chip,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 9,
                        horizontal: 16,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Habit',
                            style: GoogleFonts.manrope(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: fontChip,
                            ),
                          ),
                          SizedBox(width: 5),
                          Center(
                            child: SvgPicture.asset(
                              'lib/assets/homepage/Icon.svg',
                              width: 3,
                              height: 6,
                              color: fontChip, // optional
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              SizedBox(
                width: totalWidth,
                height: diameter,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: _avatar(
                        'lib/assets/homepage/avatarleft.png',
                        bg: Color.fromRGBO(255, 197, 202, 1),
                      ),
                    ),
          
                    Positioned(
                      left: step * 2,
                      top: 0,
                      child: _avatar(
                        'lib/assets/homepage/avatarright.png',
                        bg: Color.fromRGBO(255, 218, 163, 1),
                      ),
                    ),
          
                    Positioned(
                      left: step,
                      top: -4,
                      child: Transform.scale(
                        scale: 1.06,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.18),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: _avatar(
                            'lib/assets/homepage/avatarcenter.png',
                            bg: Color.fromRGBO(246, 229, 244, 1),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Center(
                      child: Text(
                        'You’ve seen everyone nearby',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'No more profiles match your filters. Update your preferences to find more people.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: fontChip,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: kAccent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 36,
                        ),
                        child: Text(
                          'Adjust Location',
                          style: GoogleFonts.manrope(
                            color: bg,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 249, 245, 248),
                  child: SvgPicture.asset(
                    'lib/assets/homepage/radar-2.svg',
                    width: 24,
                    height: 24,
                    color: kAccent,
                  ),
                ),
                Image.asset(
                  'lib/assets/homepage/2nd.png',
                  width: 32,
                  height: 32,
                  color: Colors.black,
                ),
                
                SvgPicture.asset(
                  'lib/assets/homepage/Events.svg',
                  width: 44,
                  height: 44,
                ),
                SvgPicture.asset(
                  'lib/assets/homepage/Blind-Mix.svg',
                  width: 44,
                  height: 44,
                ),
                SvgPicture.asset(
                  'lib/assets/homepage/Profile.svg',
                  width: 44,
                  height: 44,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar(String asset, {Color? bg}) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bg ?? Colors.grey.shade200,
      ),
      child: ClipOval(
        child: Image.asset(
          asset,
          width: diameter,
          height: diameter,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
