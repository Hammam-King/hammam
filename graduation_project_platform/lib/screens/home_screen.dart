import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/auth_cubit.dart';
import '../constants/app_colors.dart';
import '../models/project.dart';
import '../widgets/project_card.dart';
import '../widgets/search_bar_widget.dart';

/// Home Screen with search, featured projects, and latest projects
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('منصة مشاريع التخرج'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Navigate to notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              // Navigate to profile
            },
          ),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SearchBarWidget(
                      controller: _searchController,
                      onSearch: (query) {
                        // Handle search
                      },
                      onFilter: () {
                        _showFilterBottomSheet();
                      },
                    ),
                  ),

                  // Tab Bar
                  Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      labelColor: AppColors.primaryBlue,
                      unselectedLabelColor: AppColors.textSecondaryLight,
                      indicatorColor: AppColors.primaryBlue,
                      tabs: const [
                        Tab(text: 'المميزة'),
                        Tab(text: 'الأحدث'),
                        Tab(text: 'المسابقات'),
                        Tab(text: 'فرص التعاون'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildFeaturedProjects(),
            _buildLatestProjects(),
            _buildCompetitions(),
            _buildCollaborationOpportunities(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to add project screen
        },
        icon: const Icon(Icons.add),
        label: const Text('مشروع جديد'),
        backgroundColor: AppColors.primaryBlue,
      ),
    );
  }

  Widget _buildFeaturedProjects() {
    // Mock data - replace with actual data from API
    final projects = _getMockProjects().where((p) => p.isFeatured).toList();

    if (projects.isEmpty) {
      return _buildEmptyState('لا توجد مشاريع مميزة حالياً');
    }

    return RefreshIndicator(
      onRefresh: () async {
        // Refresh data
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          return ProjectCard(
            project: projects[index],
            onTap: () {
              // Navigate to project detail
            },
          );
        },
      ),
    );
  }

  Widget _buildLatestProjects() {
    final projects = _getMockProjects();

    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          return ProjectCard(
            project: projects[index],
            onTap: () {
              // Navigate to project detail
            },
          );
        },
      ),
    );
  }

  Widget _buildCompetitions() {
    return _buildEmptyState('المسابقات قريباً');
  }

  Widget _buildCollaborationOpportunities() {
    return _buildEmptyState('فرص التعاون قريباً');
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 64,
            color: AppColors.mediumGray,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondaryLight,
                ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                // Handle
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.mediumGray,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'تصفية النتائج',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      TextButton(
                        onPressed: () {
                          // Reset filters
                        },
                        child: const Text('إعادة تعيين'),
                      ),
                    ],
                  ),
                ),

                const Divider(),

                // Filter options
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildFilterSection('التخصص', [
                        'تطوير الويب',
                        'تطبيقات الجوال',
                        'الذكاء الاصطناعي',
                        'أمن المعلومات',
                      ]),
                      const SizedBox(height: 16),
                      _buildFilterSection('السنة الأكاديمية', [
                        '2024',
                        '2023',
                        '2022',
                        '2021',
                      ]),
                      const SizedBox(height: 16),
                      _buildFilterSection('التقييم', [
                        '5 نجوم',
                        '4 نجوم فأكثر',
                        '3 نجوم فأكثر',
                      ]),
                    ],
                  ),
                ),

                // Apply button
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Apply filters
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 56),
                    ),
                    child: const Text('تطبيق'),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildFilterSection(String title, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            return FilterChip(
              label: Text(option),
              onSelected: (selected) {
                // Handle filter selection
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  // Mock data for demonstration
  List<Project> _getMockProjects() {
    return [
      Project(
        id: '1',
        title: 'نظام إدارة المشاريع الذكي',
        description: 'منصة متكاملة لإدارة المشاريع باستخدام تقنيات الذكاء الاصطناعي',
        category: ProjectCategory.artificialIntelligence,
        techStack: ['Flutter', 'Python', 'TensorFlow', 'Firebase'],
        teamMembers: [
          const TeamMember(
            userId: '1',
            name: 'أحمد محمد',
            role: 'Team Leader',
          ),
        ],
        rating: 4.8,
        ratingsCount: 45,
        commentsCount: 23,
        viewsCount: 1250,
        supervisorId: 'sup1',
        supervisorName: 'د. محمد أحمد',
        academicYear: 2024,
        college: 'كلية الحاسبات والمعلومات',
        department: 'علوم الحاسب',
        isFeatured: true,
        tags: ['AI', 'Project Management', 'Flutter'],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Project(
        id: '2',
        title: 'تطبيق التعليم الإلكتروني',
        description: 'منصة تعليمية تفاعلية للطلاب والمعلمين',
        category: ProjectCategory.mobileDevelopment,
        techStack: ['Flutter', 'Node.js', 'MongoDB', 'Socket.io'],
        teamMembers: [
          const TeamMember(
            userId: '2',
            name: 'سارة علي',
            role: 'Developer',
          ),
        ],
        rating: 4.5,
        ratingsCount: 32,
        commentsCount: 15,
        viewsCount: 890,
        supervisorId: 'sup2',
        supervisorName: 'د. فاطمة حسن',
        academicYear: 2024,
        college: 'كلية الحاسبات والمعلومات',
        department: 'هندسة البرمجيات',
        tags: ['Education', 'Mobile', 'Real-time'],
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }
}
