import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PharmaVaultProApp());
}

class PharmaVaultProApp extends StatelessWidget {
  const PharmaVaultProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'PharmaVault Pro',
      debugShowCheckedModeBanner: false,
      home: PharmaVaultWebShell(),
    );
  }
}

class PharmaVaultWebShell extends StatefulWidget {
  const PharmaVaultWebShell({super.key});

  @override
  State<PharmaVaultWebShell> createState() => _PharmaVaultWebShellState();
}

class _PharmaVaultWebShellState extends State<PharmaVaultWebShell> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0F172A))
      ..loadFlutterAsset('assets/www/index.html');
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (await _controller.canGoBack()) {
          await _controller.goBack();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        body: SafeArea(
          child: WebViewWidget(controller: _controller),
        ),
      ),
    );
  }
}
