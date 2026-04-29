import 'dart:async';

import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:permission_handler/permission_handler.dart';

/// A generic widget to handle permission status.
///
/// Shows activity indicator and requests given [permission] on first build.
/// Doesn't build [child] unless the user grants permission.
class PermissionGranter extends StatefulWidget {
  const PermissionGranter({
    required this.permission,
    required this.child,
    required this.permanentDeniedMessage,
    required this.deniedMessage,
    this.openSettingsAction,
    this.onPermissionGranted,
    super.key,
  });

  /// Type of the permission.
  final Permission permission;

  /// View to build after permission granted.
  final Widget child;

  /// Message that shown when user denied permission permanently.
  final String permanentDeniedMessage;

  /// Message that shown when user denied permission.
  final String deniedMessage;

  /// When user denied permission permanently, and pressed request permission
  /// button a dialog pops and show open settings button. In this case,
  /// permission should be enabled from device settings. By default this button
  /// opens device settings, use this variable to override this button's action.
  final FutureOr<void> Function()? openSettingsAction;

  /// Calls when permission granted. Use this callback to perform operations
  /// that require this permission to be granted.
  final FutureOr<void> Function()? onPermissionGranted;

  @override
  State<PermissionGranter> createState() => _PermissionGranterState();
}

class _PermissionGranterState extends State<PermissionGranter>
    with WidgetsBindingObserver {
  PermissionStatus? _permissionStatus;
  AppLifecycleState? _appLifecycleState;

  Future<void> _handlePermission() async {
    PermissionStatus status = await widget.permission.status;

    if (status == PermissionStatus.denied) {
      status = await widget.permission.request();
    }

    if (mounted) {
      setState(() {
        _permissionStatus = status;
      });
    }
  }

  Future<void> _openAppSettings() async {
    widget.openSettingsAction != null
        ? widget.openSettingsAction!()
        : openAppSettings();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _handlePermission();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (_appLifecycleState == AppLifecycleState.paused &&
        state == AppLifecycleState.resumed) {
      _handlePermission();
    }
    _appLifecycleState = state;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final size = MediaQuery.sizeOf(context);
    if (_permissionStatus == null) {
      return const Center(child: CupertinoActivityIndicator(radius: 15));
    }

    if (_permissionStatus == PermissionStatus.granted ||
        _permissionStatus == PermissionStatus.limited) {
      widget.onPermissionGranted?.call();
      return widget.child;
    }

    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: context.th.primaryColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppIcons.error),
            Text(
              context.tr('permission-error-title'),
              style: context.textTh.titleLarge!.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              _permissionStatus == PermissionStatus.permanentlyDenied
                  ? widget.permanentDeniedMessage
                  : widget.deniedMessage,
              style: theme.titleMedium!.copyWith(color: Colors.white),
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                if (_permissionStatus == PermissionStatus.permanentlyDenied) {
                  _openAppSettings();
                } else {
                  _handlePermission();
                }
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maximumSize: WidgetStateProperty.all(
                  Size(size.width / 1.8, 50),
                ),
                minimumSize: WidgetStateProperty.all(Size(size.width / 2, 45)),
              ),
              child: Text(
                _permissionStatus == PermissionStatus.permanentlyDenied
                    ? context.tr('open-settings')
                    : context.tr('request-permission'),
                style: theme.titleMedium!.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
