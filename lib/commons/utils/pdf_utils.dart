// import 'dart:convert';
// import 'dart:io';

// import 'package:open_file/open_file.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';

// class PdfUtils {
//   static Future<String?> base64ToPdf(String base64String,
//       {String? fileName}) async {
//     try {
//       // Remove data URL prefix if present
//       final base64Content = base64String.contains(',')
//           ? base64String.split(',').last
//           : base64String;

//       // Decode base64 string
//       final bytes = base64Decode(base64Content);

//       // Request storage permission on Android
//       if (Platform.isAndroid) {
//         final status = await Permission.storage.request();
//         if (!status.isGranted) {
//           print('Storage permission denied');
//           return null;
//         }
//       }

//       // Generate filename if not provided
//       fileName ??= 'document_${DateTime.now().millisecondsSinceEpoch}.pdf';

//       // Determine the save directory
//       final directory = Platform.isAndroid
//           ? await getExternalStorageDirectory()
//           : await getApplicationDocumentsDirectory();

//       if (directory == null) {
//         print('Could not get storage directory');
//         return null;
//       }

//       // Create full file path
//       final filePath = '${directory.path}/$fileName';

//       // Write bytes to file
//       final file = File(filePath);
//       await file.writeAsBytes(bytes);

//       print('PDF saved at: $filePath');
//       return filePath;
//     } catch (e) {
//       print('Error converting Base64 to PDF: $e');
//       return null;
//     }
//   }

//   static Future<void> openPdf(String filePath) async {
//     try {
//       final result = await OpenFile.open(filePath);
//       print('Open file result: ${result.message}');
//     } catch (e) {
//       print('Error opening PDF: $e');
//     }
//   }

//   /// Saves and opens PDF in one method
//   static Future<void> saveAndOpenPdf(String base64String,
//       {String? fileName}) async {
//     final savedPath = await base64ToPdf(base64String, fileName: fileName);
//     if (savedPath != null) {
//       await openPdf(savedPath);
//     }
//   }
// }
