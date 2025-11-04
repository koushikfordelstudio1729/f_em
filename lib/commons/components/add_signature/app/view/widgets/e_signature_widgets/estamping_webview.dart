import 'dart:ui';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/bottom_sheet_constants.dart';

class EstampingWebview extends StatefulWidget {
  final String url;
  final Function(bool success)? onComplete;

  const EstampingWebview({
    super.key,
    required this.url,
    this.onComplete,
  });

  static Future<void> show(
    BuildContext context,
    String url, {
    Function(bool success)? onComplete,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          body: SafeArea(
            child: EstampingWebview(url: url, onComplete: onComplete),
          ),
        ),
      ),
    );
  }

  @override
  State<EstampingWebview> createState() => _EstampingWebviewState();
}

class _EstampingWebviewState extends State<EstampingWebview> {
  late InAppWebViewController _controller;
  bool _isLoading = true;
  bool _isProcessingCompletion = false;
  bool _performEsignDetected = false;

  @override
  void initState() {
    super.initState();
    print('DEBUG: initState called');
    // Initialization now occurs in the InAppWebView's onWebViewCreated callback.
  }

  Future<void> _injectRequestInterceptor() async {
    print('DEBUG: Injecting request interceptor');
    await _controller.evaluateJavascript(source: '''
      (function() {
        var XHR = XMLHttpRequest.prototype;
        var send = XHR.send;
        var open = XHR.open;
        
        XHR.open = function(method, url) {
          this.method = method;
          this.url = url;
          return open.apply(this, arguments);
        };
        
        XHR.send = function(data) {
          if (data) {
            window.flutter_inappwebview.callHandler('FlutterChannel', 'XHR_REQUEST:' + data.toString());
          }
          var originalOnReadyStateChange = this.onreadystatechange;
          this.onreadystatechange = function() {
            if (this.readyState === 4) {
              window.flutter_inappwebview.callHandler('FlutterChannel', 'XHR_RESPONSE:' + this.responseText);
            }
            if (originalOnReadyStateChange) {
              originalOnReadyStateChange.apply(this, arguments);
            }
          };
          return send.apply(this, arguments);
        };
      })();
    ''');
    await _controller.evaluateJavascript(source: '''
      var style = document.createElement('style');
      style.textContent = `
        body, html {
          height: 100%;
          width: 100%;
          margin: 0;
          padding: 0;
          overflow: auto !important;
          -webkit-overflow-scrolling: touch !important;
        }
        embed[type="application/pdf"], object[type="application/pdf"], iframe {
          width: 100% !important;
          height: 80% !important;
          overflow: auto !important;
        }
      `;
      document.head.appendChild(style);
    ''');
  }

  void _handleMessage(String message) {
    print('DEBUG: Handling message: $message');

    if (message.startsWith('XHR_REQUEST:')) {
      final requestData = message.substring('XHR_REQUEST:'.length);
      print('DEBUG: Request data: $requestData');

      if (requestData.contains('switchtype=performEsign')) {
        print('DEBUG: performEsign request detected!');
        _performEsignDetected = true;
      }
    } else if (message.startsWith('XHR_RESPONSE:')) {
      final responseData = message.substring('XHR_RESPONSE:'.length);
      print('DEBUG: Response data: $responseData');
      stopForFiveSeconds(responseData);
    }
  }

  void _checkForSuccessInResponse(String response) {
    print('DEBUG: Checking for success in response');
    try {
      final jsonResponse = jsonDecode(response);
      print('DEBUG: Parsed JSON response');

      if (jsonResponse['respXml'] != null) {
        final xmlResponse = jsonResponse['respXml'];
        print('DEBUG: Found XML in response: $xmlResponse');

        if (_performEsignDetected &&
            xmlResponse.contains('status="1"') &&
            xmlResponse.contains('UserX509Certificate') &&
            xmlResponse.contains('errCode=""')) {
          print('DEBUG: Success conditions met!');

          _handleSuccess();
        }
      }
    } catch (e) {
      print('DEBUG: Error parsing response: $e');
    }
  }

  void _handleSuccess() {
    print('DEBUG: Handling success');
    if (!_isProcessingCompletion) {
      _isProcessingCompletion = true;
      print('DEBUG: Closing WebView with success=true');
      widget.onComplete?.call(true);

      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  void _handleCancel() {
    print('DEBUG: Handling cancel');
    if (!_isProcessingCompletion) {
      _isProcessingCompletion = true;
      print('DEBUG: Closing WebView with success=false');
      widget.onComplete?.call(false);
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: BottomSheetConstants.bottomSheetBlurSigma,
          sigmaY: BottomSheetConstants.bottomSheetBlurSigma,
        ),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Container(
            color: BottomSheetConstants.bottomSheetBackgroundColor,
            // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        InAppWebView(
                          initialUrlRequest:
                              URLRequest(url: WebUri(widget.url)),
                          initialSettings: InAppWebViewSettings(
                            javaScriptEnabled: true,
                            supportMultipleWindows: true,
                            useWideViewPort: true,
                            loadWithOverviewMode: true,
                            disableHorizontalScroll: false,
                            verticalScrollBarEnabled: true,
                            horizontalScrollBarEnabled: true,
                          ),
                          onWebViewCreated: (controller) {
                            _controller = controller;
                            _controller.addJavaScriptHandler(
                              handlerName: 'FlutterChannel',
                              callback: (args) {
                                if (args.isNotEmpty) {
                                  _handleMessage(args[0].toString());
                                }
                                return;
                              },
                            );
                          },
                          onLoadStart: (controller, url) {
                            print('DEBUG: Page started loading: $url');
                            if (mounted) setState(() => _isLoading = true);
                          },
                          onLoadStop: (controller, url) async {
                            print('DEBUG: Page finished loading: $url');
                            if (mounted) setState(() => _isLoading = false);
                            await _injectRequestInterceptor();
                          },
                          onReceivedError: (controller, request, error) {
                            print('DEBUG: WebView error: ${error.description}');
                            ScaffoldMessenger.of(context).showSnackBar(
                              ErrorSnackbarWidget(
                                      message: 'Error: ${error.description}')
                                  .createSnackBar(),
                            );
                          },
                        ),
                        if (_isLoading)
                          const Center(
                            child: CircularProgressIndicator(),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> stopForFiveSeconds(String responseData) async {
    print("Execution paused...");
    await Future.delayed(const Duration(seconds: 15));
    print("Execution resumed after 5 seconds!");
    _checkForSuccessInResponse(responseData);
  }
}
