import 'dart:async';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool _isOffline = false;
  bool _hasLoadedOnce = false;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted);

    _checkInternet();

    _connectivitySubscription =
        Connectivity().onConnectivityChanged.listen((result) {
          _checkInternet();
        });
  }

  Future<void> _checkInternet() async {
    bool hasInternet = await InternetConnectionChecker().hasConnection;
    setState(() {
      _isOffline = !hasInternet;
    });

    if (hasInternet && !_hasLoadedOnce) {
      _controller.loadRequest(Uri.parse("https://getcarlove.com"));
      _hasLoadedOnce = true;
    }
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Device-specific safe area padding
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
        child: _isOffline
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.cloud_off, size: 80, color: Colors.grey),
              SizedBox(height: 20),
              Text(
                "No Internet Connection",
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
            ],
          ),
        )
            : ClipRect(
          child: WebViewWidget(controller: _controller),
        ),
      ),
    );
  }
}
