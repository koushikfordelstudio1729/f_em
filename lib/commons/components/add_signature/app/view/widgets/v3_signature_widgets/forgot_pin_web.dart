import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../../constants/app_icons.dart';
import '../../../../../text/app/views/custom_text_library.dart';

class ForgotPINWeb extends StatefulWidget {
  final String url;
  final String title;
  const ForgotPINWeb({super.key, required this.url, required this.title});

  @override
  _ForgotPinWebState createState() => _ForgotPinWebState();
}

class _ForgotPinWebState extends State<ForgotPINWeb> {
  late InAppWebViewController ctrlr;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // No manual controller initialization is needed here; it is provided in onWebViewCreated.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Preserves the white background.
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with back button and title.
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      color: Colors.transparent,
                      padding: const EdgeInsets.only(right: 16),
                      child: SvgPicture.asset(
                        AppIcons.leftArrowIcon,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  H2Medium(text: widget.title),
                ],
              ),
              const SizedBox(height: 16),
              // WebView container.
              Expanded(
                child: Stack(
                  children: [
                    InAppWebView(
                      initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                      initialSettings: InAppWebViewSettings(
                        javaScriptEnabled: true,
                        // The webview will inherit the Scaffold's white background.
                      ),
                      onWebViewCreated: (controller) {
                        ctrlr = controller;
                      },
                      onLoadStart: (controller, url) {
                        if (mounted) {
                          setState(() {
                            isLoading = true;
                          });
                        }
                      },
                      onLoadStop: (controller, url) async {
                        if (mounted) {
                          setState(() {
                            isLoading = false;
                          });
                        }
                      },
                      shouldOverrideUrlLoading:
                          (controller, navigationAction) async {
                        // Always allow navigation.
                        return NavigationActionPolicy.ALLOW;
                      },
                      onReceivedError: (controller, request, error) {
                        print('WebView error: ${error.description}');
                        if (mounted) {
                          setState(() {
                            isLoading = false;
                          });
                        }
                      },
                    ),
                    if (isLoading)
                      const Center(
                        child: CircularProgressIndicator(),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
