import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../models/project.dart';
import '../constants/app_colors.dart';

/// Add Project Screen with form for creating new projects
class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({super.key});

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _githubUrlController = TextEditingController();
  final _liveUrlController = TextEditingController();

  ProjectCategory _selectedCategory = ProjectCategory.webDevelopment;
  ProjectPrivacy _selectedPrivacy = ProjectPrivacy.public;
  List<String> _techStack = [];
  List<String> _tags = [];
  List<XFile> _images = [];
  List<XFile> _videos = [];
  List<PlatformFile> _documents = [];
  bool _isLoading = false;

  final _techController = TextEditingController();
  final _tagController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _githubUrlController.dispose();
    _liveUrlController.dispose();
    _techController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة مشروع جديد'),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _submitProject,
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('نشر'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Basic Information Section
            _buildSectionTitle('المعلومات الأساسية'),
            _buildTextField(
              controller: _titleController,
              label: 'عنوان المشروع',
              hint: 'أدخل عنوان المشروع',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'العنوان مطلوب';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: _descriptionController,
              label: 'وصف المشروع',
              hint: 'اكتب وصفاً تفصيلياً للمشروع',
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الوصف مطلوب';
                }
                if (value.length < 50) {
                  return 'الوصف يجب أن يكون 50 حرف على الأقل';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Category Selection
            DropdownButtonFormField<ProjectCategory>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'التصنيف',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: ProjectCategory.values.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(_getCategoryName(category)),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedCategory = value);
                }
              },
            ),
            const SizedBox(height: 24),

            // Tech Stack Section
            _buildSectionTitle('التقنيات المستخدمة'),
            _buildChipInput(
              controller: _techController,
              items: _techStack,
              onAdd: (value) {
                setState(() => _techStack.add(value));
              },
              onRemove: (value) {
                setState(() => _techStack.remove(value));
              },
              hint: 'أضف تقنية',
            ),
            const SizedBox(height: 24),

            // Links Section
            _buildSectionTitle('الروابط (اختياري)'),
            _buildTextField(
              controller: _githubUrlController,
              label: 'رابط GitHub',
              hint: 'https://github.com/username/repo',
              prefixIcon: Icons.code,
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),

            _buildTextField(
              controller: _liveUrlController,
              label: 'رابط النسخة التجريبية',
              hint: 'https://example.com',
              prefixIcon: Icons.launch,
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 24),

            // Media Section
            _buildSectionTitle('الوسائط'),
            _buildMediaUploadSection(),
            const SizedBox(height: 24),

            // Tags Section
            _buildSectionTitle('الوسوم'),
            _buildChipInput(
              controller: _tagController,
              items: _tags,
              onAdd: (value) {
                setState(() => _tags.add(value));
              },
              onRemove: (value) {
                setState(() => _tags.remove(value));
              },
              hint: 'أضف وسم',
            ),
            const SizedBox(height: 24),

            // Privacy Settings
            _buildSectionTitle('إعدادات الخصوصية'),
            _buildPrivacySelector(),
            const SizedBox(height: 32),

            // Submit Button
            ElevatedButton(
              onPressed: _isLoading ? null : _submitProject,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('نشر المشروع'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? prefixIcon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
      ),
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Widget _buildChipInput({
    required TextEditingController controller,
    required List<String> items,
    required Function(String) onAdd,
    required Function(String) onRemove,
    required String hint,
  }) {
    return Column(
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  onAdd(controller.text.trim());
                  controller.clear();
                }
              },
            ),
          ),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              onAdd(value.trim());
              controller.clear();
            }
          },
        ),
        const SizedBox(height: 12),
        if (items.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) {
              return Chip(
                label: Text(item),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => onRemove(item),
                backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                labelStyle: const TextStyle(
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildMediaUploadSection() {
    return Column(
      children: [
        // Images
        _buildMediaUploadCard(
          icon: Icons.image_outlined,
          title: 'الصور',
          count: _images.length,
          onTap: _pickImages,
          color: AppColors.primaryBlue,
        ),
        const SizedBox(height: 12),

        // Videos
        _buildMediaUploadCard(
          icon: Icons.videocam_outlined,
          title: 'الفيديوهات',
          count: _videos.length,
          onTap: _pickVideos,
          color: AppColors.primaryGreen,
        ),
        const SizedBox(height: 12),

        // Documents
        _buildMediaUploadCard(
          icon: Icons.description_outlined,
          title: 'المستندات',
          count: _documents.length,
          onTap: _pickDocuments,
          color: AppColors.accentOrange,
        ),
      ],
    );
  }

  Widget _buildMediaUploadCard({
    required IconData icon,
    required String title,
    required int count,
    required VoidCallback onTap,
    required Color color,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      count > 0 ? '$count ملف' : 'لم يتم الاختيار',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrivacySelector() {
    return Column(
      children: ProjectPrivacy.values.map((privacy) {
        return RadioListTile<ProjectPrivacy>(
          title: Text(_getPrivacyName(privacy)),
          subtitle: Text(_getPrivacyDescription(privacy)),
          value: privacy,
          groupValue: _selectedPrivacy,
          onChanged: (value) {
            if (value != null) {
              setState(() => _selectedPrivacy = value);
            }
          },
        );
      }).toList(),
    );
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        _images.addAll(images);
      });
    }
  }

  Future<void> _pickVideos() async {
    final picker = ImagePicker();
    final video = await picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      setState(() {
        _videos.add(video);
      });
    }
  }

  Future<void> _pickDocuments() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'ppt', 'pptx'],
    );

    if (result != null) {
      setState(() {
        _documents.addAll(result.files);
      });
    }
  }

  Future<void> _submitProject() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_techStack.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إضافة تقنية واحدة على الأقل'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // TODO: Upload media files first
      // TODO: Create project via API
      await Future.delayed(const Duration(seconds: 2)); // Mock delay

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم نشر المشروع بنجاح'),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('حدث خطأ: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String _getCategoryName(ProjectCategory category) {
    switch (category) {
      case ProjectCategory.webDevelopment:
        return 'تطوير الويب';
      case ProjectCategory.mobileDevelopment:
        return 'تطبيقات الجوال';
      case ProjectCategory.artificialIntelligence:
        return 'الذكاء الاصطناعي';
      case ProjectCategory.machineLearning:
        return 'التعلم الآلي';
      case ProjectCategory.dataScience:
        return 'علم البيانات';
      case ProjectCategory.cybersecurity:
        return 'أمن المعلومات';
      case ProjectCategory.iot:
        return 'إنترنت الأشياء';
      case ProjectCategory.blockchain:
        return 'البلوك تشين';
      case ProjectCategory.gamesDevelopment:
        return 'تطوير الألعاب';
      case ProjectCategory.cloudComputing:
        return 'الحوسبة السحابية';
      case ProjectCategory.networking:
        return 'الشبكات';
      case ProjectCategory.embedded:
        return 'الأنظمة المضمنة';
      case ProjectCategory.other:
        return 'أخرى';
    }
  }

  String _getPrivacyName(ProjectPrivacy privacy) {
    switch (privacy) {
      case ProjectPrivacy.public:
        return 'عام';
      case ProjectPrivacy.private:
        return 'خاص';
      case ProjectPrivacy.unlisted:
        return 'غير مدرج';
    }
  }

  String _getPrivacyDescription(ProjectPrivacy privacy) {
    switch (privacy) {
      case ProjectPrivacy.public:
        return 'يمكن للجميع مشاهدة المشروع';
      case ProjectPrivacy.private:
        return 'المشروع خاص بك فقط';
      case ProjectPrivacy.unlisted:
        return 'متاح فقط عبر الرابط المباشر';
    }
  }
}
