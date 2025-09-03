import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final WebViewController _controller;
  bool _isOffline = false;
  bool _isLoaded = false; // WebView loaded state

  @override
  void initState() {
    super.initState();

    // Fullscreen mode (status bar & notch-safe)
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            setState(() {
              _isLoaded = true; // WebView loaded
            });
          },
        ),
      );

    _checkInternet();
  }

  Future<void> _checkInternet() async {
    bool hasInternet = await InternetConnectionChecker().hasConnection;
    setState(() {
      _isOffline = !hasInternet;
    });
    if (hasInternet) {
      _controller.loadRequest(Uri.parse("https://getcarlove.com"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // WebView or offline screen
          _isOffline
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
              : WebViewWidget(controller: _controller),

          // Splash overlay while WebView not fully loaded
          if (!_isLoaded)
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/backgroud_splash.png"),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
                child: Center(
                  child: Image.asset(
                    "assets/icon/home_logo.png",
                    width: 200,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
