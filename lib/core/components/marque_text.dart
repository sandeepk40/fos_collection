import "package:flutter/material.dart";

class MarqueeTextWidget extends StatefulWidget {
  @override
  _MarqueeTextWidgetState createState() => _MarqueeTextWidgetState();
  const  MarqueeTextWidget({required this.text});
  final String text;

} 

class _MarqueeTextWidgetState extends State<MarqueeTextWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  final double speed = 100;

  double textWidth = 0;
  double screenWidth = 0;

  final GlobalKey _textKey = GlobalKey();

  @override
  void initState() {
    super.initState();
_controller = AnimationController(vsync: this);
  _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

  WidgetsBinding.instance.addPostFrameCallback((_) {
    final textRenderBox =
        _textKey.currentContext?.findRenderObject() as RenderBox?;
    if (textRenderBox != null) {
      setState(() {
        textWidth = textRenderBox.size.width;
        screenWidth = MediaQuery.of(context).size.width;

        final duration = Duration(
          milliseconds: (((textWidth + screenWidth) / speed) * 1000).toInt(),
        );

        _controller.duration = duration;
        _controller.repeat();
      });
    }
  });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Color(0xffF0FAFF),
        ),
        height: 48,
        width: 320,
        child: ClipRect(
          child: Align(
            alignment: Alignment.centerLeft,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (_, child) {
                final offset =
                    (1 - _animation.value) * (textWidth + 320) - textWidth;
                return Transform.translate(
                  offset: Offset(offset, 0),
                  child: child,
                );
              },
              child: Text(
                widget.text,
                key: _textKey,
                style: TextStyle(
                    fontSize: 12,
                    color: Color(0xff4D4D4F),
                    fontWeight: FontWeight.w600),
                maxLines: 1,
                overflow: TextOverflow.visible,
                softWrap: false,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
