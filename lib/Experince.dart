import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [

            // 🔵 TOP HALF GRADIENT SECTION
            Container(
              height: screenHeight * 0.40,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [

                  // 🔹 Bubble Circles
                  Positioned(
                    top: 40,
                    left: 30,
                    child: CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white.withOpacity(0.08),
                    ),
                  ),
                  Positioned(
                    top: 100,
                    right: 40,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white.withOpacity(0.06),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 80,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white.withOpacity(0.05),
                    ),
                  ),

                  // 🔥 Header Content
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.work,
                          size: 35,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Work Experience",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Professional journey so far",
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ⚪ BOTTOM WHITE SECTION
            Container(
              margin: EdgeInsets.only(top: screenHeight * 0.35),
              padding: const EdgeInsets.all(25),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(45),
                  topRight: Radius.circular(45),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // 🔹 EXPERIENCE CARD 1
                  Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Date Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Jun 2023 - Present",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Cybersecurity Intern",
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(

                            children: const [
                              Icon(Icons.business_outlined, size: 20),
                              SizedBox(width: 6),
                              Text(
                                "National Informatics  \nCenter",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(width: 20),
                              Icon(Icons.location_on_outlined, size: 20),
                              SizedBox(width: 6),
                              Text(
                                "Cbpur",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          // Bullet Points
                          buildBullet(
                              "Completed a 6-month internship as a Cybersecurity Intern."),
                          buildBullet(
                              "Performed security testing using Burp Suite and Wireshark."),
                          buildBullet(
                              "Analyzed OWASP Top 10 vulnerabilities and mitigation techniques."),
                          buildBullet(
                              "Learned to secure web applications from common cyber attacks."),
                          buildBullet(
                              "Successfully earned internship certification."),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔹 EXPERIENCE CARD 2
                  Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Date Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.purple,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Jun 2023 - Present",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Mobile App Devloper Intern",
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(

                            children: const [
                              Icon(Icons.business_outlined, size: 20),
                              SizedBox(width: 6),
                              Text(
                                "National Informatics  \nCenter",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(width: 20),
                              Icon(Icons.location_on_outlined, size: 20),
                              SizedBox(width: 6),
                              Text(
                                "Cbpur",
                                style: TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          // Bullet Points
                          buildBullet(
                              "Gained 8 months of experience in Mobile App Development at National Informatics Centre (NIC), a Government of India organization."
                          ),

                          buildBullet(
                              "Developed a mobile application named 'Diploma Dosta' using Flutter and Dart."
                          ),

                          buildBullet(
                              "Collaborated with a team to design, develop, and deploy the application successfully."
                          ),

                          buildBullet(
                              "Received mentorship and technical guidance from experienced NIC professionals throughout the development process."
                          ),

                          buildBullet(
                              "Successfully completed and delivered the project as part of my final year diploma."
                          ),

                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 BULLET WIDGET
  Widget buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.purple)),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
