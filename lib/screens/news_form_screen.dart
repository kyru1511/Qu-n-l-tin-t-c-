import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class NewsFormScreen extends StatefulWidget {
  final News? news;

  const NewsFormScreen({Key? key, this.news}) : super(key: key);

  @override
  _NewsFormScreenState createState() => _NewsFormScreenState();
}

class _NewsFormScreenState extends State<NewsFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _imageController;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.news?.title ?? '');
    _contentController = TextEditingController(text: widget.news?.content ?? '');
    _imageController = TextEditingController(text: widget.news?.imageUrl ?? '');
    
    _imageController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final provider = Provider.of<NewsProvider>(context, listen: false);
      final String imageUrl = _imageController.text.isNotEmpty 
          ? _imageController.text 
          : 'https://picsum.photos/seed/${DateTime.now().millisecondsSinceEpoch}/400/200';

      if (widget.news == null) {
        final newNews = News(
          id: '',
          title: _titleController.text,
          description: _contentController.text.length > 50 
              ? _contentController.text.substring(0, 50) 
              : _contentController.text,
          content: _contentController.text,
          imageUrl: imageUrl,
          publishedAt: DateTime.now(),
        );
        await provider.addNews(newNews);
      } else {
        final updatedNews = News(
          id: widget.news!.id,
          title: _titleController.text,
          description: _contentController.text.length > 50 
              ? _contentController.text.substring(0, 50) 
              : _contentController.text,
          content: _contentController.text,
          imageUrl: imageUrl,
          publishedAt: widget.news!.publishedAt,
          isFavorite: widget.news!.isFavorite,
        );
        await provider.updateNews(updatedNews);
      }
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.news == null ? 'Đã đăng tin mới thành công!' : 'Đã cập nhật tin tức!'),
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: ${e.toString()}'), 
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.news != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          isEdit ? 'Chỉnh Sửa' : 'Đăng Tin',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImagePreview(),
              const SizedBox(height: 30),
              _buildInputLabel('Tiêu đề bài viết'),
              _buildTextField(
                controller: _titleController,
                hint: 'Nhập tiêu đề...',
                validator: (v) => v!.isEmpty ? 'Vui lòng nhập tiêu đề' : null,
              ),
              const SizedBox(height: 20),
              _buildInputLabel('Link hình ảnh'),
              _buildTextField(
                controller: _imageController,
                hint: 'Dán URL hình ảnh tại đây...',
              ),
              const SizedBox(height: 20),
              _buildInputLabel('Nội dung bài viết'),
              _buildTextField(
                controller: _contentController,
                hint: 'Nội dung chi tiết...',
                maxLines: 10,
                validator: (v) => v!.isEmpty ? 'Vui lòng nhập nội dung' : null,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: _isSubmitting
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : Text(
                          isEdit ? 'CẬP NHẬT NGAY' : 'ĐĂNG BÀI NGAY',
                          style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
                        ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2D3142), fontSize: 14),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: _imageController.text.isNotEmpty
            ? Image.network(
                _imageController.text,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => const Center(child: Icon(Icons.broken_image, size: 40, color: Colors.grey)),
              )
            : const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate_outlined, size: 40, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('Xem trước hình ảnh', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
      ),
    );
  }
}
