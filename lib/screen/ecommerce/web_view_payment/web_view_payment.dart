import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class StripeCheckoutWeb extends StatefulWidget {
  final String checkoutUrl;
  final String successUrl;
  final String cancelUrl;
  final Function onSuccess;
  final Function onCancel;

  const StripeCheckoutWeb({
    super.key,
    required this.checkoutUrl,
    required this.successUrl,
    required this.cancelUrl,
    required this.onSuccess,
    required this.onCancel,
  });

  @override
  StripeCheckoutWebState createState() => StripeCheckoutWebState();
}

class StripeCheckoutWebState extends State<StripeCheckoutWeb> {
  late WebViewController _controller;
  bool _isLoading = true;
  bool _paymentCompleted = false;

  String _getSessionIdFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final sessionId = uri.queryParameters['session_id'];
      return sessionId ?? '';
    } catch (e) {
      developer.log('Error parsing URL: $e', name: 'CheckoutWeb');
      return '';
    }
  }

  bool _isUrlMatch(String url, String pattern) {
    developer.log('Checking URL match:', name: 'CheckoutWeb');
    developer.log('URL: $url', name: 'CheckoutWeb');
    developer.log('Pattern: $pattern', name: 'CheckoutWeb');

    try {
      final uri = Uri.parse(url);
      final patternUri = Uri.parse(pattern.replaceAll('{CHECKOUT_SESSION_ID}', '[^&]+'));

      // For success URL, check if the path and host match
      if (pattern.contains('{CHECKOUT_SESSION_ID}')) {
        final isHostMatch = uri.host == patternUri.host;
        final isPathMatch = uri.path == patternUri.path;

        // If it's a success URL, we should have a session_id
        final sessionId = _getSessionIdFromUrl(url);
        final hasSessionId = sessionId.isNotEmpty;

        developer.log('Host match: $isHostMatch, Path match: $isPathMatch, Has session ID: $hasSessionId',
            name: 'CheckoutWeb');

        return isHostMatch && isPathMatch && hasSessionId;
      }

      // For cancel URL, just check if the base URL matches
      return uri.host == patternUri.host && uri.path == patternUri.path;
    } catch (e) {
      developer.log('Error in URL matching: $e', name: 'CheckoutWeb');
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            developer.log('Page started loading: $url', name: 'CheckoutWeb');
            setState(() => _isLoading = true);
            _checkForSuccessOrCancel(url);
          },
          onPageFinished: (String url) {
            developer.log('Page finished loading: $url', name: 'CheckoutWeb');
            setState(() => _isLoading = false);
            _checkForSuccessOrCancel(url);
          },
          onNavigationRequest: (NavigationRequest request) {
            developer.log('Navigation request: ${request.url}', name: 'CheckoutWeb');
            _checkForSuccessOrCancel(request.url);
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.checkoutUrl));
  }

  void _checkForSuccessOrCancel(String url) {
    if (_paymentCompleted) return;

    if (_isUrlMatch(url, widget.successUrl)) {
      developer.log('Success URL matched', name: 'CheckoutWeb');
      setState(() => _paymentCompleted = true);

      // Add a small delay to ensure the success page is shown
      Timer(const Duration(milliseconds: 1500), () {
        developer.log('Calling onSuccess', name: 'CheckoutWeb');
        widget.onSuccess();
      });
    } else if (_isUrlMatch(url, widget.cancelUrl)) {
      developer.log('Cancel URL matched', name: 'CheckoutWeb');
      widget.onCancel();
    } else {
      developer.log('URL did not match success or cancel patterns', name: 'CheckoutWeb');
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (await _controller.canGoBack()) {
          await _controller.goBack();
          return false;
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              if (await _controller.canGoBack()) {
                await _controller.goBack();
              } else {
                Navigator.of(context).pop();
              }
            },
          ),
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(
                child: CircularProgressIndicator(),
              ),
          ],
        ),
      ),
    );
  }
}
