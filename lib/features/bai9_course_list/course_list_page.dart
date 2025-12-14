import 'dart:math';
import 'package:flutter/material.dart';

class Course {
  final String name;
  final String code;
  final int students;

  Course({required this.name, required this.code, required this.students});
}

class CourseListPage extends StatefulWidget {
  const CourseListPage({super.key});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  final List<Course> _courses = [
    Course(
      name: 'XML và ứng dụng - Nhóm 1',
      code: '2025-2026.1.TIN4583.001',
      students: 58,
    ),
    Course(
      name: 'Lập trình ứng dụng cho các t...',
      code: '2025-2026.1.TIN4403.006',
      students: 55,
    ),
    Course(
      name: 'Lập trình ứng dụng cho các t...',
      code: '2025-2026.1.TIN4403.005',
      students: 52,
    ),
    Course(
      name: 'Lập trình ứng dụng cho các t...',
      code: '2025-2026.1.TIN4403.004',
      students: 50,
    ),
    Course(
      name: 'Lập trình ứng dụng cho các t...',
      code: '2025-2026.1.TIN4403.003',
      students: 52,
    ),
  ];

  final List<Color> _palette = const [
    Color(0xFF2962FF),
    Color(0xFF1976D2),
    Color(0xFF1E88E5),
    Color(0xFF6A1B9A),
    Color(0xFF00897B),
    Color(0xFFF4511E),
  ];

  late final List<Color> _colors;

  @override
  void initState() {
    super.initState();
    final rnd = Random();
    _colors = List.generate(
      _courses.length,
      (_) => _palette[rnd.nextInt(_palette.length)],
    );
  }

  void _onMenu(String value, Course c) {
    String msg = switch (value) {
      'view' => 'Xem chi tiết: ${c.name}',
      'edit' => 'Chỉnh sửa: ${c.name}',
      'delete' => 'Xóa: ${c.name}',
      _ => '',
    };
    if (msg.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách lớp học'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _courses.length,
        itemBuilder: (context, index) {
          final c = _courses[index];
          final color = _colors[index];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  blurRadius: 8,
                  color: Colors.black.withOpacity(0.2),
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        c.code,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${c.students} học viên',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.95),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 4,
                  top: 2,
                  child: PopupMenuButton<String>(
                    onSelected: (v) => _onMenu(v, c),
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'view',
                        child: ListTile(
                          leading: Icon(
                            Icons.remove_red_eye_outlined,
                            size: 20,
                          ),
                          title: Text('Xem chi tiết'),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          leading: Icon(Icons.edit_outlined, size: 20),
                          title: Text('Chỉnh sửa'),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: ListTile(
                          leading: Icon(Icons.delete_outline, size: 20),
                          title: Text('Xóa'),
                        ),
                      ),
                    ],
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
