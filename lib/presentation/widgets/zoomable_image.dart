import 'package:flutter/material.dart';

class ZoomableImage extends StatefulWidget {
  final String url;

  const ZoomableImage({super.key, required this.url});

  @override
  State<ZoomableImage> createState() => _ZoomableImageState();
}

class _ZoomableImageState extends State<ZoomableImage>
    with SingleTickerProviderStateMixin {

  double _scale = 1.0;
  double _baseScale = 1.0;

  Offset _offset = Offset.zero;
  Offset _baseOffset = Offset.zero;

  bool _zooming = false;

  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<Offset> _offsetAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScaleStart(ScaleStartDetails d) {
    _zooming = true;
    _baseScale = _scale;
    _baseOffset = _offset;
  }

  void _onScaleUpdate(ScaleUpdateDetails d) {
    setState(() {
      _scale = (_baseScale * d.scale).clamp(1.0, 4.0);
      _offset = _baseOffset + d.focalPointDelta;
    });
  }

  void _onScaleEnd(ScaleEndDetails d) {

    _scaleAnim = Tween(
      begin: _scale,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _offsetAnim = Tween(
      begin: _offset,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward(from: 0);

    _controller.addListener(() {
      setState(() {
        _scale = _scaleAnim.value;
        _offset = _offsetAnim.value;
      });
    });

    _controller.addStatusListener((s) {
      if (s == AnimationStatus.completed) {
        _zooming = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onScaleStart: _onScaleStart,
      onScaleUpdate: _onScaleUpdate,
      onScaleEnd: _onScaleEnd,
      child: Stack(
       // alignment: Alignment.center,
        children: [

          /// DARK BACKGROUND
          if (_zooming)
            AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: (_scale - 1).clamp(0, 1),
              child: Container(color: Colors.black),
            ),

          /// IMAGE TRANSFORM
          Transform.translate(
            offset: _offset,
            child: Transform.scale(
              scale: _scale,
              child: Image.network(
                widget.url,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}