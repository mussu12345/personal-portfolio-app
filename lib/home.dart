import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _launchGitHub() async {
    final Uri url = Uri.parse("https://github.com/mussu12345");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _launchLinkedin() async {
    final Uri url = Uri.parse("https://www.linkedin.com/in/muskan-mubarak-a58848268/");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> _downloadResume() async {
    final Uri url = Uri.parse(
        "https://raw.githubusercontent.com/mussu12345/https-github.com-mussu12345-my_project/main/muskan1%20resume.pdf");
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 70, bottom: 50),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                  child: const CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('Asessets/Images/muskan.jpeg'),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Muskan",
                  style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Computer Science & Engineering",
                  style: TextStyle(color: Colors.white70, fontSize: 25, fontWeight: FontWeight.bold),
                ),
                const Text(
                  "B.E 2027 | CGPA: 8.85",
                  style: TextStyle(color: Colors.white70, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Row(
                  children: const [
                    SizedBox(width: 40),
                    Icon(Icons.mail, color: Colors.white70, size: 24),
                    SizedBox(width: 6),
                    Text("muskanmubarak19@gmail.com", style: TextStyle(color: Colors.white70, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    SizedBox(width: 100),
                    Icon(Icons.phone, color: Colors.white70, size: 24),
                    SizedBox(width: 6),
                    Text("+91 9141931771", style: TextStyle(color: Colors.white70, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    SizedBox(width: 80),
                    Icon(Icons.location_on, color: Colors.white70, size: 24),
                    SizedBox(width: 6),
                    Text(" Bengaluru, Karnataka", style: TextStyle(color: Colors.white70, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: _launchLinkedin,
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                        ),
                        child: SvgPicture.asset(
                          "Asessets/icons/linkedin.svg",
                          height: 28,
                          width: 30,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: _launchGitHub,
                      child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                        ),
                        child: SvgPicture.asset(
                          "Asessets/icons/github.svg",
                          height: 28,
                          width: 30,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),
                ElevatedButton.icon(
                  onPressed: _downloadResume,
                  icon: const Icon(Icons.download),
                  label: const Text("Download Resume"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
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
