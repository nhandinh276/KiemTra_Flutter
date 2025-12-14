// lib/features/bai8_hue_specialties/hue_specialties_page.dart
import 'package:flutter/material.dart';

class HueSpecialtiesPage extends StatelessWidget {
  const HueSpecialtiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final specialties = [
      _Specialty(
        name: 'Bánh bột lọc',
        description: 'Nhân tôm, vỏ trong suốt dai mềm.',
        tag: 'Đặc sản',
        imageAsset: 'assets/images/hue/banh_bot_loc.jpg',
      ),
      _Specialty(
        name: 'Bún bò Huế',
        description: 'Nước lèo cay đậm, thịt bò, chả cua.',
        tag: 'Món nước',
        imageAsset: 'assets/images/hue/bun_bo_hue.jpg',
      ),
      _Specialty(
        name: 'Bánh hỏi Nem lụi',
        description: 'Thịt nướng xiên sả ăn kèm rau sống.',
        tag: 'Đặc sản',
        imageAsset: 'assets/images/hue/banh_hoi_nem_lui.jpg',
      ),
      _Specialty(
        name: 'Hến xúc bánh tráng',
        description: 'Hến xào thơm ăn kèm bánh tráng mè.',
        tag: 'Đặc sản',
        imageAsset: 'assets/images/hue/hen_xuc_banh_trang.jpg',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F2FF),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),

            // Tiêu đề trên cùng
            const Text(
              'Đặc Sản Huế',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Thanh chọn địa điểm + ngày + lọc + bản đồ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _RoundedButton(
                          icon: Icons.location_on_outlined,
                          label: 'Huế',
                          alignLeft: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _RoundedButton(
                          icon: Icons.calendar_month_outlined,
                          label: 'Oct • 27',
                          alignLeft: false,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _RoundedTextButton(
                          icon: Icons.filter_list,
                          label: 'Lọc',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _RoundedTextButton(
                          icon: Icons.map_outlined,
                          label: 'Bản đồ',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Danh sách các món ăn dạng card lớn – giống hình
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: specialties.length,
                itemBuilder: (context, index) {
                  final sp = specialties[index];
                  return _SpecialtyCard(specialty: sp);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Specialty {
  final String name;
  final String description;
  final String tag;
  final String imageAsset;

  _Specialty({
    required this.name,
    required this.description,
    required this.tag,
    required this.imageAsset,
  });
}

class _SpecialtyCard extends StatelessWidget {
  final _Specialty specialty;

  const _SpecialtyCard({required this.specialty});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      margin: const EdgeInsets.only(bottom: 14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Ảnh nền
            Image.asset(specialty.imageAsset, fit: BoxFit.cover),

            // lớp mờ phía trên
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.15),
                    Colors.black.withOpacity(0.60),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            // Nội dung text
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    specialty.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    specialty.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orangeAccent,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          specialty.tag,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Icon trái tim bên phải
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  shape: BoxShape.circle,
                ),
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(Icons.favorite_border, size: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Nút bo tròn trắng có icon
class _RoundedButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool alignLeft;

  const _RoundedButton({
    required this.icon,
    required this.label,
    this.alignLeft = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        mainAxisAlignment: alignLeft
            ? MainAxisAlignment.start
            : MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

// Nút text (Lọc, Bản đồ)
class _RoundedTextButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _RoundedTextButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
