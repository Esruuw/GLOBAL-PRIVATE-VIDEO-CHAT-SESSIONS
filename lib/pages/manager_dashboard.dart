import 'package:flutter/material.dart';

class ManagerDashboard extends StatelessWidget {
  const ManagerDashboard({super.key});

  // January 2026 calendar data
  final List<int> _januaryDays = const [
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31
  ];
  final List<int> _emptyStart = const [0, 0, 0]; // 3 empty cells before 1st (Wed)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 50,
                floating: false,
                pinned: true,
                backgroundColor: const Color.fromARGB(255, 5, 5, 5).withOpacity(0.95),
                elevation: 0,
                title: const Text(
                  'MANAGER',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                centerTitle: false,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined, color: Color(0xFF4A5568)),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.person_outline, color: Color(0xFF4A5568)),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 8),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      border: const Border(
                        bottom: BorderSide(color: Color(0xFFE2E8F0), width: 1),
                      ),
                    ),
                  ),
                ),
              ),

              // Calendar Section
              SliverToBoxAdapter(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.calendar_today, size: 20, color: Color(0xFF4A5568)),
                          SizedBox(width: 8),
                          Text(
                            'January',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E2A3E),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Weekday headers
                      const Row(
                        children: [
                          Expanded(child: Center(child: Text('S', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                          Expanded(child: Center(child: Text('M', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                          Expanded(child: Center(child: Text('T', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                          Expanded(child: Center(child: Text('W', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                          Expanded(child: Center(child: Text('T', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                          Expanded(child: Center(child: Text('F', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                          Expanded(child: Center(child: Text('S', style: TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF718096))))),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Calendar grid
                      Column(
                        children: _buildCalendarRows(),
                      ),
                    ],
                  ),
                ),
              ),

              // Scheduled Voice Notification Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0xFF7C3AED),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Scheduled Voice Notification',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 242, 243, 244),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // User Cards List
              SliverList(
                delegate: SliverChildListDelegate([
                  _buildUserCard(
                    userName: 'User name',
                    isOnline: true,
                  ),
                  _buildUserCard(
                    userName: 'User name',
                    isOnline: true,
                  ),
                  _buildUserCard(
                    userName: 'User names',
                    isOnline: true,
                  ),
                  const SizedBox(height: 20),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCalendarRows() {
    List<Widget> rows = [];
    List<int> allCells = [..._emptyStart, ..._januaryDays];
    int cellCount = allCells.length;
    int rowCount = (cellCount / 7).ceil();

    for (int i = 0; i < rowCount; i++) {
      int start = i * 7;
      int end = (i + 1) * 7;
      List<int> weekCells = allCells.sublist(start, end > cellCount ? cellCount : end);
      // Pad the last row if needed
      while (weekCells.length < 7) {
        weekCells.add(0);
      }

      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: weekCells.map((day) {
              return Expanded(
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: day == 0
                      ? const SizedBox.shrink()
                      : Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: day == 14 // Highlight a sample day (14th) for visual interest
                                ? const Color(0xFF7C3AED).withOpacity(0.1)
                                : null,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            day.toString(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: day == 14 ? FontWeight.w600 : FontWeight.normal,
                              color: day == 14 ? const Color(0xFF7C3AED) : const Color(0xFF2D3748),
                            ),
                          ),
                        ),
                ),
              );
            }).toList(),
          ),
        ),
      );
    }
    return rows;
  }

  Widget _buildUserCard({
    required String userName,
    required bool isOnline,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: const Color(0xFFEDF2F7), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar with online indicator
              Stack(
                children: [
                  ClipOval(
                    child: Image.asset(
                      "assets/galaxy.jpg",
                      height: 48,
                      width: 48,
                      fit: BoxFit.cover,
                    ),
                  ),
                  if (isOnline)
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: Color(0xFF10B981),
                          shape: BoxShape.circle,
                          border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 2)),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E2A3E),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF10B981),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Online',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF718096),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Action buttons
          Row(
            children: [
              _buildActionButton(
                icon: Icons.mic,
                label: 'Record',
                onTap: () {},
              ),
              const SizedBox(width: 12),
              _buildActionButton(
                icon: Icons.videocam,
                label: 'Video',
                onTap: () {},
              ),
              const SizedBox(width: 12),
              _buildActionButton(
                icon: Icons.save,
                label: 'Save',
                onTap: () {},
              ),
              const SizedBox(width: 12),
              _buildActionButton(
                icon: Icons.delete_outline,
                label: 'Delete',
                onTap: () {},
                isDestructive: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isDestructive ? const Color(0xFFFEF2F2).withOpacity(0.95) : const Color(0xFFF8FAFF).withOpacity(0.95),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDestructive ? const Color(0xFFFECACA) : const Color(0xFFE2E8F0),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isDestructive ? const Color(0xFFEF4444) : const Color(0xFF4A5568),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isDestructive ? const Color(0xFFEF4444) : const Color(0xFF4A5568),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}