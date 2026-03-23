import 'package:flutter/material.dart';


class FullScreenImage extends StatefulWidget {
  final String imageUrl;
  FullScreenImage({required this.imageUrl});

  @override
  _FullScreenImageState createState() => _FullScreenImageState();
}

class _FullScreenImageState extends State<FullScreenImage> {
  final TransformationController _controller = TransformationController();
  bool _isZoomed = false;

  void _toggleZoom() {
    setState(() {
      if (_isZoomed) {
        _controller.value = Matrix4.identity(); // Reset to default size
      } else {
        // Zoom in to 2x scale
        _controller.value = Matrix4.identity()..scale(2.0);
      }
      _isZoomed = !_isZoomed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background looks better for photos
      appBar: AppBar(backgroundColor: Colors.transparent, iconTheme: IconThemeData(color: Colors.white)),
      body: Center(
        child: GestureDetector(
          onTap: _toggleZoom, // Tap to zoom in/out
          child: InteractiveViewer(
            transformationController: _controller,
            boundaryMargin: EdgeInsets.all(20),
            minScale: 0.5,
            maxScale: 5.0,
            child: Image.network(
              scale: .01,
              widget.imageUrl,
              fit: BoxFit.cover,
              alignment: Alignment.center,),
          ),
        ),
      ),
    );
  }
}
