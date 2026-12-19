import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

Color watchAppHeader(BuildContext context) =>
    Theme.of(context).extension<WatchAppColors>()?.header ??
    AppPalette.classic.header;

class WatchAppBackground extends StatelessWidget {
  const WatchAppBackground({
    super.key,
    required this.logoSpace,
    this.topInset = 0,
  });
  final double logoSpace;
  final double topInset;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Colors.transparent],
      ).createShader(rect),
      child: ColoredBox(
        color: watchAppHeader(context),
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(top: topInset),
            child: Image.asset(
              'assets/branding/watchapp.png',
              height: logoSpace,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Scroll the logo and content together when the keyboard reduces the available height.
class WatchAppScreen extends StatelessWidget {
  const WatchAppScreen({
    super.key,
    this.title,
    this.logoFraction = .34,
    this.aboveLogo,
    required this.body,
  });
  final Widget? title;
  final double logoFraction;
  final Widget? aboveLogo;

  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title == null
          ? null
          : AppBar(
              title: title,
              backgroundColor: watchAppHeader(context),
              foregroundColor: Colors.black,
              surfaceTintColor: Colors.transparent,
            ),
      body: LayoutBuilder(
        builder: (context, bounds) {
          final top = title == null ? MediaQuery.paddingOf(context).top : 0.0;
          final headerHeight = aboveLogo == null ? 0.0 : 104.0;
          final height =
              ((bounds.maxHeight - top) * logoFraction).clamp(72.0, 320.0) *
              (aboveLogo == null ? 1.0 : .85);
          return SingleChildScrollView(
            child: Stack(
              children: [
                Positioned.fill(
                  child: WatchAppBackground(
                    logoSpace: height,
                    topInset: top + headerHeight,
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: bounds.maxHeight,
                    minWidth: bounds.maxWidth,
                  ),
                  child: SafeArea(
                    top: title == null,
                    child: Column(
                      children: [
                        if (aboveLogo != null)
                          SizedBox(
                            height: headerHeight,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(20, 44, 20, 0),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: aboveLogo,
                              ),
                            ),
                          ),
                        SizedBox(height: height),
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: 620,
                            minHeight: aboveLogo == null
                                ? 0
                                : (bounds.maxHeight -
                                          top -
                                          MediaQuery.paddingOf(context).bottom -
                                          headerHeight -
                                          height)
                                      .clamp(0.0, double.infinity),
                          ),
                          child: body,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
