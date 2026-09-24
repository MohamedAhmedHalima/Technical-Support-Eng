// import 'package:flutter/material.dart';
//
// import 'apk_update_service.dart';
//
// class TestUpdateButton extends StatefulWidget {
//   const TestUpdateButton({super.key});
//
//   @override
//   State<TestUpdateButton> createState() => _TestUpdateButtonState();
// }
//
// class _TestUpdateButtonState extends State<TestUpdateButton> {
//   bool _isDownloading = false;
//   double _progress = 0;
//
//   final String apkUrl =
//       'https://github.com/MohamedAhmedHalima/Inspection-Releases/releases/download/v1.0.0/inspection-v1.0.2.apk';
//   Future<void> _downloadAndInstall() async {
//     try {
//       setState(() {
//         _isDownloading = true;
//         _progress = 0;
//       });
//
//       final service = ApkUpdateService();
//
//       final apkPath = await service.downloadApk(
//         apkUrl: apkUrl,
//         onProgress: (progress) {
//           setState(() {
//             _progress = progress;
//           });
//         },
//       );
//
//       setState(() {
//         _isDownloading = false;
//       });
//
//       await service.installApk(apkPath);
//     } catch (e) {
//       setState(() {
//         _isDownloading = false;
//       });
//
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Update failed: $e'),
//         ),
//       );
//       print('Update failed: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_isDownloading) {
//       return Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           LinearProgressIndicator(value: _progress),
//           const SizedBox(height: 8),
//           Text('${(_progress * 100).toStringAsFixed(0)}%'),
//         ],
//       );
//     }
//
//     return ElevatedButton(
//       onPressed: _downloadAndInstall,
//       child: const Text('Test Update'),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'package:environment/core/theme/app_colors.dart';
import 'package:environment/shared/widgets/basic_text.dart';
import 'apk_update_service.dart';

class ForceUpdateDialog extends StatefulWidget {
  final String apkUrl;

  const ForceUpdateDialog({
    super.key,
    required this.apkUrl,
  });

  @override
  State<ForceUpdateDialog> createState() => _ForceUpdateDialogState();
}

class _ForceUpdateDialogState extends State<ForceUpdateDialog> {
  bool _isDownloading = false;
  double _progress = 0;

  Future<void> _downloadAndInstall() async {
    try {
      setState(() {
        _isDownloading = true;
        _progress = 0;
      });

      final service = ApkUpdateService();

      final apkPath = await service.downloadApk(
        apkUrl: widget.apkUrl,
        onProgress: (progress) {
          if (!mounted) return;

          setState(() {
            _progress = progress;
          });
        },
      );

      final started = await service.installApk(apkPath);

      if (started && mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isDownloading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Update failed\n$e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: BasicText(titleText: "تحديث اجبارى",color: AppColors.red,fontWeight: FontWeight.bold,),
      content: _isDownloading
          ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
          const SizedBox(height: 16),
          LinearProgressIndicator(value: _progress),
          const SizedBox(height: 16),
          Text(
            "${(_progress * 100).toStringAsFixed(0)}%",
            style: const TextStyle(fontSize: 18),
          ),
                  ],
                )
          :   Padding(
            padding: const EdgeInsets.all(20.0),
            child: BasicText(titleText:
                    " لديك تحديث جديد للتطبيق , "
              "\n يرجى تنزيل التحديث .",textAlign: TextAlign.center,
                  ),
          ),
      actions: _isDownloading
          ? []
          : [
        ElevatedButton(
          onPressed: _downloadAndInstall,
          child: const Text("تنزيل"),
        ),
      ],
    );
  }
}
