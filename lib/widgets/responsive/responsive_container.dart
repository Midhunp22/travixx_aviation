import 'package:flutter/widgets.dart';
import 'package:travixx_aviation/core/constants/app_breakpoint.dart';

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double maxwidth;
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxwidth = AppBreakpoints.maxContentWidth,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double horizontalPadding;
        if (constraints.maxWidth < AppBreakpoints.mobile) {
          horizontalPadding = 16;
        } else if (constraints.maxWidth < AppBreakpoints.tablet) {
          horizontalPadding = 24;
        } else {
          horizontalPadding = 32;
        }
        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxwidth),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: horizontalPadding,
              ),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
