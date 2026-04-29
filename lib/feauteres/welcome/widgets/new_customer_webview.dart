import 'package:auto_route/auto_route.dart';
import 'package:farmer/feauteres/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage(name: "NewCustomerWebview")
class NewCustomerWebviewScreen extends StatefulWidget {
  const NewCustomerWebviewScreen({required this.url, super.key});

  final String url;

  @override
  State<NewCustomerWebviewScreen> createState() =>
      _NewCustomerWebviewScreenState();
}

class _NewCustomerWebviewScreenState extends State<NewCustomerWebviewScreen> {
  final _controller = WebViewController();

  @override
  void initState() {
    _controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: WebViewWidget(controller: _controller));
  }
}
