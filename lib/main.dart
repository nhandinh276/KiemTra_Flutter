// lib/main.dart
import 'package:flutter/material.dart';

// ====== IMPORT CÁC BÀI ======
// Bài 1–3: basic state
import 'features/bai1_change_color/change_color_page.dart';
import 'features/bai2_counter/counter_page.dart';
import 'features/bai3_countdown_timer/countdown_timer_page.dart';

// Bài 4: form login / register UI đẹp
import 'features/bai4_auth_forms_ui/login_page.dart';
import 'features/bai4_auth_forms_ui/register_page.dart';

// Bài 5: News API
import 'features/bai5_news_api/screens/list_news_creen.dart';

// Bài 6: DummyJSON login + profile
import 'features/bai6_dummyjson_login_profile/screens/login_screen.dart';

// Bài 7–9: UI tĩnh
import 'features/bai7_saved_places/saved_places_page.dart';
import 'features/bai8_hue_specialties/hue_specialties_page.dart';
import 'features/bai9_course_list/course_list_page.dart';

// Bài 10: Fakestore API
import 'features/bai10_fakestore_products/screens/my_product.dart';

// Bài 11: MyHomePage (Xin chào mọi người)
import 'features/bai11_hello/my_home_page.dart';

void main() {
  runApp(const DemoApp());
}

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Demos",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF7F2FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),

      // 🔹 DÙNG NAMED ROUTE CHO TRANG CHỦ
      initialRoute: '/',
      routes: {'/': (_) => const MasterDetailPage()},
    );
  }
}

class MasterDetailPage extends StatefulWidget {
  const MasterDetailPage({super.key});

  @override
  State<MasterDetailPage> createState() => _MasterDetailPageState();
}

class _MasterDetailPageState extends State<MasterDetailPage> {
  int selectedIndex = 0;

  // Danh sách bài + mô tả + icon
  final List<_LessonItem> lessons = [
    _LessonItem(
      title: "Bài 1",
      description: "Đổi màu nền (Change Color App)",
      icon: Icons.color_lens,
    ),
    _LessonItem(
      title: "Bài 2",
      description: "Bộ đếm tăng / giảm (Counter)",
      icon: Icons.exposure_plus_1,
    ),
    _LessonItem(
      title: "Bài 3",
      description: "Đếm ngược thời gian (Countdown Timer)",
      icon: Icons.timer,
    ),
    _LessonItem(
      title: "Bài 4",
      description: "Form Đăng nhập – UI đẹp",
      icon: Icons.login,
    ),
    _LessonItem(
      title: "Bài 4",
      description: "Form Đăng ký tài khoản – UI đẹp",
      icon: Icons.app_registration,
    ),
    _LessonItem(
      title: "Bài 5",
      description: "Tin tức mới nhất (NewsAPI)",
      icon: Icons.article_outlined,
    ),
    _LessonItem(
      title: "Bài 6",
      description: "Đăng nhập DummyJSON + Profile",
      icon: Icons.person_outline,
    ),
    _LessonItem(
      title: "Bài 7",
      description: "Saved Places – danh sách địa điểm",
      icon: Icons.place_outlined,
    ),
    _LessonItem(
      title: "Bài 8",
      description: "Đặc sản Huế – danh sách món ăn",
      icon: Icons.restaurant_menu,
    ),
    _LessonItem(
      title: "Bài 9",
      description: "Danh sách khóa học / lớp học",
      icon: Icons.school_outlined,
    ),
    _LessonItem(
      title: "Bài 10",
      description: "Danh sách sản phẩm (Fakestore API)",
      icon: Icons.shopping_bag_outlined,
    ),
    _LessonItem(
      title: "Bài 11",
      description: "Xin chào mọi người + Icon + Mobile",
      icon: Icons.favorite,
    ),
  ];

  // Các màn hình giao diện tương ứng
  final List<Widget> pages = [
    const ChangeColorPage(), // Bài 1
    const CounterScreen(), // Bài 2
    const CountdownTimerPage(), // Bài 3
    const LoginPage(), // Bài 4 - Login
    const RegisterPage(), // Bài 4 - Register
    ListNewsScreen(), // Bài 5
    const LoginScreen(), // Bài 6
    const SavedPlacesPage(), // Bài 7
    const HueSpecialtiesPage(), // Bài 8
    const CourseListPage(), // Bài 9
    const MyProduct(), // Bài 10
    const MyHomePage(), // Bài 11
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách Bài tập"), centerTitle: true),
      body: Row(
        children: [
          // MENU TRÁI
          Container(
            width: 290,
            color: Colors.grey.shade200,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    "Bài tập | Giao diện",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                const Divider(height: 1),

                Expanded(
                  child: ListView.separated(
                    itemCount: lessons.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, color: Colors.black12),
                    itemBuilder: (context, index) {
                      final item = lessons[index];
                      final selected = index == selectedIndex;

                      return InkWell(
                        onTap: () {
                          setState(() => selectedIndex = index);
                        },
                        child: Container(
                          color: selected ? Colors.white : Colors.grey.shade200,
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 12,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 10,
                                  top: 2,
                                ),
                                child: Icon(
                                  item.icon,
                                  size: 22,
                                  color: selected
                                      ? Colors.blue
                                      : Colors.grey.shade700,
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: selected
                                            ? FontWeight.bold
                                            : FontWeight.w600,
                                        color: selected
                                            ? Colors.blue
                                            : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.description,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // NỘI DUNG BÊN PHẢI
          Expanded(
            child: Container(
              color: Colors.white,
              child: IndexedStack(index: selectedIndex, children: pages),
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonItem {
  final String title;
  final String description;
  final IconData icon;

  _LessonItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}
