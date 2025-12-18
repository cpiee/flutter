import 'package:flutter/material.dart';


class CourseListPage extends StatelessWidget {
  const CourseListPage({super.key});

  final List<Map<String, String>> courses = const [
    {
      "title": "XML và ứng dụng - Nhóm 1",
      "code": "2025-2026.1.TIN4583.001",
      "students": "58 học viên",
    },
    {
      "title": "Lập trình ứng dụng cho các thiết bị di động",
      "code": "2025-2026.1.TIN4403.006",
      "students": "55 học viên",
    },
    {
      "title": "Lập trình ứng dụng cho các thiết bị di động",
      "code": "2025-2026.1.TIN4403.005",
      "students": "52 học viên",
    },
    {
      "title": "Lập trình ứng dụng cho các thiết bị di động",
      "code": "2025-2026.1.TIN4403.004",
      "students": "50 học viên",
    },
    {
      "title": "Lập trình ứng dụng cho các thiết bị di động",
      "code": "2025-2026.1.TIN4403.003",
      "students": "52 học viên",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách môn học"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 5,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade900,
                    Colors.blue.shade400,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course["title"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    course["code"]!,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    course["students"]!,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
