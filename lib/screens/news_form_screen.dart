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
    
    // Thêm listener để cập nhật preview khi link thay đổi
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
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 10),
                Text(widget.news == null ? 'Đã thêm tin tức thành công' : 'Đã cập nhật tin tức thành công'),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: ${e.toString()}'), 
            backgroundColor: Colors.red,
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
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text(
          isEdit ? 'Chỉnh sửa tin tức' : 'Thêm tin tức mới',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionHeader('Thông tin cơ bản', Icons.article_outlined),
                SizedBox(height: 15),
                _buildTextField(
                  controller: _titleController,
                  label: 'Tiêu đề tin tức',
                  hint: 'Nhập tiêu đề hấp dẫn...',
                  icon: Icons.title,
                  validator: (value) => value == null || value.isEmpty ? 'Tiêu đề không được để trống' : null,
                ),
                SizedBox(height: 20),
                _buildTextField(
                  controller: _contentController,
                  label: 'Nội dung chi tiết',
                  hint: 'Viết nội dung tin tức tại đây...',
                  icon: Icons.description_outlined,
                  maxLines: 8,
                  validator: (value) => value == null || value.isEmpty ? 'Nội dung không được để trống' : null,
                ),
                SizedBox(height: 25),
                _buildSectionHeader('Hình ảnh minh họa', Icons.image_outlined),
                SizedBox(height: 15),
                _buildTextField(
                  controller: _imageController,
                  label: 'Link ảnh (URL)',
                  hint: 'https://example.com/image.jpg',
                  icon: Icons.link,
                ),
                SizedBox(height: 15),
                _buildImagePreview(),
                SizedBox(height: 40),
                Container(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 2,
                    ),
                    child: _isSubmitting
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            isEdit ? 'LƯU THAY ĐỔI' : 'ĐĂNG TIN TỨC',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                          ),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImagePreview() {
    final String url = _imageController.text.trim();
    
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: url.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image_search, size: 40, color: Colors.grey[400]),
                    SizedBox(height: 8),
                    Text('Chưa có hình ảnh', style: TextStyle(color: Colors.grey[500])),
                  ],
                ),
              )
            : Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image_outlined, size: 40, color: Colors.red[300]),
                        SizedBox(height: 8),
                        Text('Link ảnh không hợp lệ', style: TextStyle(color: Colors.red[300])),
                      ],
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(child: CircularProgressIndicator());
                },
              ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.blue[800]),
        SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.blue[800],
            letterSpacing: 1.1,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.blueGrey[400]),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          labelStyle: TextStyle(color: Colors.blueGrey[600]),
          hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        ),
      ),
    );
  }
}
