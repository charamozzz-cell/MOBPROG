import 'package:material_ui/material_ui.dart';

class PostImage extends StatelessWidget {
  final String? imagePath;

  const PostImage({
    super.key,
    this.imagePath,
  });

  Widget _buildFallback() {
    return Container(
      width: double.infinity,
      height: 200,
      color: Colors.grey[300],
      child: const Center(
        child: Icon(
          Icons.image_not_supported,
          size: 50,
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.trim().isEmpty) {
      return _buildFallback();
    }

    final bool isNetworkImage =
        imagePath!.startsWith('http://') ||
        imagePath!.startsWith('https://');

    if (isNetworkImage) {
      return Image.network(
        imagePath!,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallback();
        },
      );
    }

    return Image.asset(
      imagePath!,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallback();
      },
    );
  }
}
