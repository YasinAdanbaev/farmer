import 'package:flutter/material.dart';

final routeAwareObserver = RouteObserver();

abstract class RouteAwareWidget<T extends StatefulWidget> extends State<T>
    with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeAwareObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
  }

  @override
  void dispose() {
    routeAwareObserver.unsubscribe(this);
    super.dispose();
  }
}
