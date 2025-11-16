import 'package:flutter/material.dart';
import '../models/project.dart';
import '../constants/app_colors.dart';

/// Project card widget for displaying project information
class ProjectCard extends StatelessWidget {
  final Project project;
  final VoidCallback onTap;

  const ProjectCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project Image
            _buildProjectImage(),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Featured Badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          project.title,
                          style: Theme.of(context).textTheme.titleLarge,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (project.isFeatured)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'مميز',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    project.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),

                  // Tech Stack
                  _buildTechStack(),
                  const SizedBox(height: 12),

                  // Stats Row
                  _buildStatsRow(context),
                  const SizedBox(height: 12),

                  // Team and Supervisor
                  _buildTeamInfo(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectImage() {
    if (project.images.isNotEmpty) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Image.network(
          project.images.first.url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _buildPlaceholderImage();
          },
        ),
      );
    }
    return _buildPlaceholderImage();
  }

  Widget _buildPlaceholderImage() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: const Icon(
          Icons.folder_outlined,
          size: 64,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildTechStack() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: project.techStack.take(4).map((tech) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            tech,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Row(
      children: [
        // Rating
        _buildStatItem(
          icon: Icons.star,
          value: project.rating.toStringAsFixed(1),
          color: AppColors.warning,
        ),
        const SizedBox(width: 16),

        // Views
        _buildStatItem(
          icon: Icons.visibility_outlined,
          value: _formatCount(project.viewsCount),
          color: AppColors.primaryBlue,
        ),
        const SizedBox(width: 16),

        // Comments
        _buildStatItem(
          icon: Icons.comment_outlined,
          value: _formatCount(project.commentsCount),
          color: AppColors.primaryGreen,
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTeamInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Team members
        if (project.teamMembers.isNotEmpty) ...[
          Row(
            children: [
              const Icon(Icons.people_outline, size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  project.teamMembers.map((m) => m.name).join(', '),
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],

        // Supervisor
        if (project.supervisorName != null)
          Row(
            children: [
              const Icon(Icons.school_outlined, size: 16),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  'المشرف: ${project.supervisorName}',
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

        const SizedBox(height: 4),

        // Department and Year
        Row(
          children: [
            const Icon(Icons.business_outlined, size: 16),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '${project.department} • ${project.academicYear}',
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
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
