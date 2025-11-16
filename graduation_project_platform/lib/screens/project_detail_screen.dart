import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/project.dart';
import '../constants/app_colors.dart';

/// Project Detail Screen showing full project information
class ProjectDetailScreen extends StatefulWidget {
  final String projectId;

  const ProjectDetailScreen({
    super.key,
    required this.projectId,
  });

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Project? _project; // Replace with actual data fetching

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadProject();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadProject() {
    // TODO: Fetch project from API
    // For now, using mock data
    setState(() {
      _project = Project(
        id: widget.projectId,
        title: 'نظام إدارة المشاريع الذكي',
        description:
            'منصة متكاملة لإدارة المشاريع باستخدام تقنيات الذكاء الاصطناعي. يهدف هذا المشروع إلى تسهيل عملية إدارة المشاريع وتتبع التقدم والتعاون بين أعضاء الفريق.',
        category: ProjectCategory.artificialIntelligence,
        techStack: ['Flutter', 'Python', 'TensorFlow', 'Firebase', 'Node.js'],
        teamMembers: [
          const TeamMember(
            userId: '1',
            name: 'أحمد محمد',
            role: 'Team Leader',
          ),
          const TeamMember(
            userId: '2',
            name: 'سارة علي',
            role: 'Backend Developer',
          ),
          const TeamMember(
            userId: '3',
            name: 'محمود حسن',
            role: 'AI Engineer',
          ),
        ],
        rating: 4.8,
        ratingsCount: 45,
        commentsCount: 23,
        viewsCount: 1250,
        githubUrl: 'https://github.com/example/project',
        liveUrl: 'https://example.com/demo',
        supervisorId: 'sup1',
        supervisorName: 'د. محمد أحمد',
        academicYear: 2024,
        college: 'كلية الحاسبات والمعلومات',
        department: 'علوم الحاسب',
        isFeatured: true,
        tags: ['AI', 'Project Management', 'Flutter', 'Machine Learning'],
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_project == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            // App Bar with Image
            SliverAppBar(
              expandedHeight: 250,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  _project!.title,
                  style: const TextStyle(
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
                background: _buildHeaderImage(),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    // Share project
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.bookmark_border),
                  onPressed: () {
                    // Bookmark project
                  },
                ),
              ],
            ),

            // Tab Bar
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverTabBarDelegate(
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.primaryBlue,
                  unselectedLabelColor: AppColors.textSecondaryLight,
                  indicatorColor: AppColors.primaryBlue,
                  tabs: const [
                    Tab(text: 'نظرة عامة'),
                    Tab(text: 'الفريق'),
                    Tab(text: 'التقييمات'),
                  ],
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildOverviewTab(),
            _buildTeamTab(),
            _buildRatingsTab(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeaderImage() {
    if (_project!.images.isNotEmpty) {
      return Image.network(
        _project!.images.first.url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildPlaceholderImage();
        },
      );
    }
    return _buildPlaceholderImage();
  }

  Widget _buildPlaceholderImage() {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: const Icon(
        Icons.folder_outlined,
        size: 80,
        color: Colors.white,
      ),
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats
          _buildStatsRow(),
          const SizedBox(height: 24),

          // Description
          _buildSection(
            title: 'وصف المشروع',
            child: Text(
              _project!.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),

          // Tech Stack
          _buildSection(
            title: 'التقنيات المستخدمة',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _project!.techStack.map((tech) {
                return Chip(
                  label: Text(tech),
                  backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                  labelStyle: const TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                );
              }).toList(),
            ),
          ),

          // Links
          if (_project!.githubUrl != null || _project!.liveUrl != null)
            _buildSection(
              title: 'الروابط',
              child: Column(
                children: [
                  if (_project!.githubUrl != null)
                    _buildLinkButton(
                      icon: Icons.code,
                      label: 'الكود المصدري',
                      url: _project!.githubUrl!,
                    ),
                  if (_project!.liveUrl != null) ...[
                    const SizedBox(height: 8),
                    _buildLinkButton(
                      icon: Icons.launch,
                      label: 'النسخة التجريبية',
                      url: _project!.liveUrl!,
                    ),
                  ],
                ],
              ),
            ),

          // Academic Info
          _buildSection(
            title: 'المعلومات الأكاديمية',
            child: Column(
              children: [
                _buildInfoRow('الكلية', _project!.college),
                _buildInfoRow('القسم', _project!.department),
                _buildInfoRow('السنة الأكاديمية', _project!.academicYear.toString()),
                if (_project!.supervisorName != null)
                  _buildInfoRow('المشرف', _project!.supervisorName!),
              ],
            ),
          ),

          // Tags
          if (_project!.tags.isNotEmpty)
            _buildSection(
              title: 'الوسوم',
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _project!.tags.map((tag) {
                  return Chip(
                    label: Text('#$tag'),
                    backgroundColor: AppColors.lightGray,
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTeamTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _project!.teamMembers.length,
      itemBuilder: (context, index) {
        final member = _project!.teamMembers[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.primaryBlue,
              child: Text(
                member.name[0],
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(member.name),
            subtitle: Text(member.role),
            trailing: IconButton(
              icon: const Icon(Icons.message_outlined),
              onPressed: () {
                // Contact team member
              },
            ),
            onTap: () {
              // View member profile
            },
          ),
        );
      },
    );
  }

  Widget _buildRatingsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating Summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    _project!.rating.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.primaryBlue,
                        ),
                  ),
                  const SizedBox(height: 8),
                  RatingBarIndicator(
                    rating: _project!.rating,
                    itemBuilder: (context, index) => const Icon(
                      Icons.star,
                      color: AppColors.warning,
                    ),
                    itemCount: 5,
                    itemSize: 24,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_project!.ratingsCount} تقييم',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Add Rating Button
          ElevatedButton.icon(
            onPressed: () {
              _showRatingDialog();
            },
            icon: const Icon(Icons.star_outline),
            label: const Text('قيم المشروع'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
            ),
          ),
          const SizedBox(height: 24),

          // Comments
          Text(
            'التعليقات',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          _buildCommentsList(),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatCard('التقييم', _project!.rating.toStringAsFixed(1),
            Icons.star, AppColors.warning),
        _buildStatCard('المشاهدات', _formatCount(_project!.viewsCount),
            Icons.visibility, AppColors.primaryBlue),
        _buildStatCard('التعليقات', _formatCount(_project!.commentsCount),
            Icons.comment, AppColors.primaryGreen),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        child,
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkButton({
    required IconData icon,
    required String label,
    required String url,
  }) {
    return OutlinedButton.icon(
      onPressed: () => _launchUrl(url),
      icon: Icon(icon),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
      ),
    );
  }

  Widget _buildCommentsList() {
    // Mock comments
    return Column(
      children: List.generate(
        3,
        (index) => Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: AppColors.primaryBlue,
                      radius: 20,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مستخدم ${index + 1}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            'منذ ${index + 1} أيام',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    RatingBarIndicator(
                      rating: 4.5,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star,
                        color: AppColors.warning,
                      ),
                      itemCount: 5,
                      itemSize: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'مشروع ممتاز ويستحق التقدير. العمل احترافي والفكرة مبتكرة.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                // Request collaboration
              },
              icon: const Icon(Icons.people_outline),
              label: const Text('طلب تعاون'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                // Contact team
              },
              icon: const Icon(Icons.message_outlined),
              label: const Text('تواصل'),
            ),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog() {
    double rating = 0;
    final commentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('قيم المشروع'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RatingBar.builder(
              initialRating: 0,
              minRating: 1,
              direction: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: AppColors.warning,
              ),
              onRatingUpdate: (value) {
                rating = value;
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: commentController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'أضف تعليقك (اختياري)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // Submit rating
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم إضافة تقييمك بنجاح')),
              );
            },
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح الرابط')),
        );
      }
    }
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverTabBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return false;
  }
}
