import "package:flutter/material.dart";

class CustomBannerWdiegt extends StatelessWidget {
  final String text;

  const CustomBannerWdiegt({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
       
        final textPainter = TextPainter(
          text: TextSpan(
            text: text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          textDirection: TextDirection.ltr,
        );

        textPainter.layout(); 

        double textWidth = textPainter.width;
        double bannerWidth = textWidth + 60; 

        return CustomPaint(
          size: Size(bannerWidth, 25), 
          painter: BannerWidget(text: text),
        );
      },
    );
  }
}

class BannerWidget extends CustomPainter {
  const BannerWidget({required this.text});
  final String text;
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = Colors.lightBlue.shade100;

    Path path = Path();
    path.moveTo(20, 0); 
    path.lineTo(size.width, 0); 
    path.lineTo(size.width, size.height); 
    path.lineTo(20, size.height); 
    path.lineTo(35, size.height / 2); 
    path.close();

    canvas.drawPath(path, paint);
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: Colors.grey[800],
          fontSize: 12, 
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(maxWidth: size.width);

    final textOffset = Offset(
      (size.width - textPainter.width) / 1.3,
      (size.height - textPainter.height) / 2 - 1, 
    );

    textPainter.paint(canvas, textOffset);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}