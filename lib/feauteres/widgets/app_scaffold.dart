import 'package:auto_route/auto_route.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

/// Application's scaffold, provides a default top bar to the screens.
///
/// This widget by default;
/// * Closes the keyboard when wins the gesture arena.
/// * Places a home button to the bottom center of the view. Pushes
/// [HomeScreen] to the navigator stack on button tap and clears previous
/// routes if authorization is completed before.
/// To prevent this behaviour, see [clearRoutesOnHomeTap].
///
/// > To send a pop result to the previous route, use [onBackPressed]. Only
/// shows back button if navigator has previous route. This **doesn't**
/// overrides Android back button behaviour.
///
/// > To create trailing text, see;
///  {@macro AppScaffold.trailing.toTrailingText}
class AppScaffold extends StatefulWidget {
  const AppScaffold({
    required this.body,
    this.trailing,
    this.leading,
    this.title,
    this.onBackPressed,
    this.hasAppBar = true,
    this.hasBackButton = true,
    this.extendBodyBehindAppBar = false,
    this.extendBody = true,
    this.resizeToAvoidBottomInset = true,
    this.backgroundColor,
    this.customAppBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.floatingActionButtonAnimator,
    super.key,
  });

  final Widget? bottomNavigationBar;

  /// The primary content of the scaffold.
  final Widget body;

  /// By default builds an app bar top of the screen. To prevent this behaviour
  /// set [hasAppBar] to false.
  final bool hasAppBar;

  /// Right section of app bar. This can be any widget, use following shortcut
  /// to place a descriptive text for screen.
  /// ___
  /// {@macro AppScaffold.trailing.toTrailingText}
  final Widget? trailing;

  final Widget? leading;

  /// A centered widget to use as title in the app bar.
  final String? title;

  /// If true, and an [hasAppBar] is set to true (by default), then the height
  /// of the [body] is extended to include the height of the app bar and the
  /// top of the body is aligned with the top of the app bar.
  final bool extendBodyBehindAppBar;

  /// If true, and [bottomNavigationBar] or [persistentFooterButtons] is specified,
  /// then the [body] extends to the bottom of the Scaffold, instead of only
  /// extending to the top of the [bottomNavigationBar] or the [persistentFooterButtons].
  final bool extendBody;

  /// The color of the [Material] widget that underlies the entire Scaffold.
  ///
  /// The theme's [ThemeData.scaffoldBackgroundColor] by default.
  final Color? backgroundColor;

  /// The callback for custom behaviour on back button tap.
  /// Doesn't overrides Android back button behaviour.
  ///
  /// ___
  /// By default, calls [router.pop].
  final VoidCallback? onBackPressed;

  /// When the device's keyboard appears the Scaffold's ancestor [MediaQuery]
  /// widget's [MediaQueryData.viewInsets] changes and the Scaffold will
  /// be rebuilt. By default the scaffold's [body] is resized to make
  /// room for the keyboard. To prevent the resize set
  /// [resizeToAvoidBottomInset] to false.
  final bool resizeToAvoidBottomInset;

  /// By defaul, a back button places to the horizontally start of the app bar.
  ///
  /// Set to false to hide back button.
  final bool hasBackButton;

  /// Sets the AppBar.
  final PreferredSizeWidget? customAppBar;

  /// Non required floatingActionButton
  final Widget? floatingActionButton;

  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final FloatingActionButtonAnimator? floatingActionButtonAnimator;

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: widget.backgroundColor,
        appBar:
            widget.hasAppBar
                ? widget.customAppBar ?? _buildAppBar(context)
                : null,
        bottomNavigationBar: widget.bottomNavigationBar,
        resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
        extendBody: widget.extendBody,
        extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
        body: widget.body,
        floatingActionButton: widget.floatingActionButton,
        floatingActionButtonLocation: widget.floatingActionButtonLocation,
        floatingActionButtonAnimator: widget.floatingActionButtonAnimator,
      ),
    );
  }

  PreferredSize _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size(double.infinity, 45.h),
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        height: double.infinity,
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: EdgeInsets.only(right: 20.w, bottom: 8.h),
        child: SafeArea(
          child: Stack(
            children: [
              if (widget.hasBackButton &&
                  context.router.canPop(ignorePagelessRoutes: true))
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onPressed: widget.onBackPressed ?? router.maybePop,
                    padding: EdgeInsets.zero,
                    icon: SizedBox(
                      height: 18.h,
                      width: 62,
                      child: SvgPicture.asset(AppIcons.backIcon),
                    ),
                  ),
                ),
              if (widget.leading != null)
                Align(alignment: Alignment.centerLeft, child: widget.leading!),
              if (widget.title != null)
                Center(
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.7,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.center,
                            child: Text(
                              widget.title!,
                              style: context.textTh.titleMedium!,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (widget.trailing != null)
                Align(
                  alignment: Alignment.centerRight,
                  child: widget.trailing!,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
