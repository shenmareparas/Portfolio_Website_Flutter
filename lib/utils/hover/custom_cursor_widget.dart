import 'package:material_ui/material_ui.dart';

class CustomCursor extends MouseRegion {
  static const pointer = 'pointer';
  const CustomCursor({
    super.key,
    required super.child,
    String cursorStyle = pointer,
  }) : super(cursor: SystemMouseCursors.click);
}

typedef OnPointerEnter = void Function(PointerEvent event);
typedef OnPointerExit = void Function(PointerEvent event);

class StrikeThroughOnHover extends StatefulWidget {
  final OnPointerEnter onEnterListener;
  final OnPointerExit onExitListener;
  final Widget child;

  const StrikeThroughOnHover({
    super.key,
    required this.child,
    required this.onEnterListener,
    required this.onExitListener,
  });

  @override
  StrikeThroughOnHoverState createState() => StrikeThroughOnHoverState();
}

class StrikeThroughOnHoverState extends State<StrikeThroughOnHover> {
  final nonHoverTransform = Matrix4.identity();
  final hoverTransform = Matrix4.identity()..translateByDouble(0, -10, 0, 1);

  final bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (e) => widget.onEnterListener(e),
      onExit: (e) => widget.onExitListener(e),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: _hovering ? hoverTransform : nonHoverTransform,
        child: widget.child,
      ),
    );
  }
}
