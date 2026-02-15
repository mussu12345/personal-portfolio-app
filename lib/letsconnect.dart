import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConnectPage extends StatelessWidget {
  const ConnectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // 🔵 TOP GRADIENT SECTION
            Container(
              height: screenHeight * 0.45,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  // 🔹 Decorative Circles
                  const Positioned(
                    top: 40,
                    left: 30,
                    child: CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white24,
                    ),
                  ),
                  const Positioned(
                    top: 120,
                    right: 40,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white10,
                    ),
                  ),

                  // 🔥 Header + Stats
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.featured_play_list,
                          size: 35,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Featured Projects",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            buildStatCard("7+", "Projects"),
                            buildStatCard("2", "Internships"),
                            buildStatCard("8+", "Certificates"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ⚪ BOTTOM SECTION
            Container(
              margin: EdgeInsets.only(top: screenHeight * 0.40),
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  ProjectCard(
                    title: "AI Based Automation Framework",
                    description:
                    "AI-based automation framework for handling grievances efficiently using NLP/API.",
                    imageUrl:
                    "https://tse4.mm.bing.net/th/id/OIP.2_rl7EQDxlFe6bPe4eT6hAHaEK?cb=defcachec2&rs=1&pid=ImgDetMain&o=7&rm=3",
                    bgColor: const Color(0xFFE3F2FD),
                    technologies: ["HTML", "CSS", "JavaScript", "Node+Express","PHP","Mysql"],
                  ),

                  const SizedBox(height: 20),

                  ProjectCard(
                    title: "Women-Empowerment Cell System",
                    description:
                    "Digital platform designed to support, protect, and empower women within educational institutions. Users can raise concerns, report issues, and seek guidance related to safety and personal development.",
                    imageUrl:
                    "https://blogs.perficient.com/files/women.png",
                    bgColor: const Color(0xFFE8F5E9),
                    technologies: [
                      "HTML", "CSS", "JavaScript", "Mysql",

                    ],
                  ),

                  const SizedBox(height: 20),

                  ProjectCard(
                    title: "Travel Ticket Booking System",
                    description:
                    "Web-based application to simplify and automate booking of travel tickets for flights. Users can search routes, check schedules, compare prices, and book securely online.",
                    imageUrl:
                    "https://www.pixelstalk.net/wp-content/uploads/2016/08/Travel-Download-Free-Images-HD.jpg",
                    bgColor: const Color(0xFFFFF3E0),
                    technologies: ["HTML", "CSS", "JavaScript", "Node+Express","MangoDB"],
                  ),

                  const SizedBox(height: 20),

                  ProjectCard(
                    title: "Personal Portfolio",
                    description:
                    "A personal portfolio showcasing skills, projects, and achievements. Highlights technical skills, problem-solving, and personal brand for career growth.",
                    imageUrl:
                    "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d",
                    bgColor: const Color(0xFFF3E5F5),
                    technologies: ["Flutter", "Dart", "UI/UX"],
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
}

//////////////////////////////////////////////////////////
// 🔹 GLASS STAT CARD
//////////////////////////////////////////////////////////
Widget buildStatCard(String number, String label) {
  return Container(
    width: 100,
    padding: const EdgeInsets.symmetric(vertical: 18),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: Colors.white.withOpacity(0.3),
      ),
    ),
    child: Column(
      children: [
        Text(
          number,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}

//////////////////////////////////////////////////////////
// 🔥 REUSABLE PROJECT CARD WITH TECHNOLOGIES
//////////////////////////////////////////////////////////
class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final Color bgColor;
  final List<String> technologies;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.bgColor,
    this.technologies = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project Image
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(25)),
            child: Image.network(
              imageUrl,
              height: 170,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                // Description
                Text(
                  description,
                  textAlign: TextAlign.left,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 15),

                // Technologies Chips
                if (technologies.isNotEmpty)
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: technologies
                        .map(
                          (tech) => Chip(
                        label: Text(
                          tech,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 10),
                      ),
                    )
                        .toList(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
