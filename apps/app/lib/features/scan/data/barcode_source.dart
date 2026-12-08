import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

enum BarcodeSourceStatus { ready, permissionDenied, unavailable }

/// Abstraction over the camera scanner so widgets can be tested without one.
abstract class BarcodeSource {
  /// Raw decoded values.
  Stream<String> get codes;
  Future<BarcodeSourceStatus> start();
  Widget buildPreview(BuildContext context);

  /// The torch: null when the device has none (or it is not known yet),
  /// else whether it is on.
  ValueListenable<bool?> get torchOn;
  Future<void> toggleTorch();
  Future<void> dispose();
}

class MobileBarcodeSource implements BarcodeSource {
  MobileBarcodeSource()
    : _controller = MobileScannerController(
        autoStart: false,
        formats: const [
          BarcodeFormat.ean13,
          BarcodeFormat.ean8,
          BarcodeFormat.upcA,
          BarcodeFormat.upcE,
        ],
      );

  final MobileScannerController _controller;
  final _torchOn = ValueNotifier<bool?>(null);
  bool _listening = false;

  void _syncTorch() {
    final t = _controller.value.torchState;
    _torchOn.value = switch (t) {
      TorchState.unavailable => null,
      TorchState.on => true,
      _ => false,
    };
  }

  @override
  ValueListenable<bool?> get torchOn => _torchOn;

  @override
  Future<void> toggleTorch() async {
    try {
      await _controller.toggleTorch();
    } catch (_) {
      // No torch, or the camera is busy: the button simply does nothing.
    }
  }

  @override
  Stream<String> get codes => _controller.barcodes
      .expand((c) => c.barcodes)
      .map((b) => b.rawValue)
      .where((v) => v != null)
      .cast<String>();

  @override
  Future<BarcodeSourceStatus> start() async {
    if (!_listening) {
      _listening = true;
      _controller.addListener(_syncTorch);
    }
    try {
      try {
        await _controller.start();
      } on MobileScannerException catch (e) {
        if (e.errorCode != MobileScannerErrorCode.controllerNotAttached) {
          rethrow;
        }
        // The preview widget was not in the tree yet; retry once after the
        // next frame has attached it.
        await WidgetsBinding.instance.endOfFrame;
        await _controller.start();
      }
      return BarcodeSourceStatus.ready;
    } on MobileScannerException catch (e) {
      return e.errorCode == MobileScannerErrorCode.permissionDenied
          ? BarcodeSourceStatus.permissionDenied
          : BarcodeSourceStatus.unavailable;
    } catch (_) {
      return BarcodeSourceStatus.unavailable;
    }
  }

  @override
  Widget buildPreview(BuildContext context) =>
      MobileScanner(controller: _controller);

  @override
  Future<void> dispose() async {
    _controller.removeListener(_syncTorch);
    _torchOn.dispose();
    await _controller.dispose();
  }
}

/// Creates a fresh source per scan screen; overridden in tests.
final barcodeSourceFactoryProvider = Provider<BarcodeSource Function()>(
  (ref) =>
      () => MobileBarcodeSource(),
);
