import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/utils/file_size_utils.dart';
import 'package:em_signer_flutter/commons/utils/pdf_render_native.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;

class Utils {
  Future<List<PdfPageData>> convertPdfToImages(
      String base64String, BuildContext context, int documentIndex) async {
    List<PdfPageData> pdfPageDataList = [];

    try {
      // Validate base64 string
      if (!isValidBase64(base64String)) {
        print("❌ Invalid base64 string provided");
        return [];
      }

      // Decode base64 string to bytes
      Uint8List pdfBytes = base64Decode(base64String);

      // Save PDF to temporary file
      final tempDir = await getTemporaryDirectory();
      final pdfFile = File(
          '${tempDir.path}/temp_${DateTime.now().millisecondsSinceEpoch}.pdf');
      await pdfFile.writeAsBytes(pdfBytes);

      print("✅ PDF file saved at ${pdfFile.path}");

      // Get PDF info using native method
      final rawPdfInfo = await NativePdfRenderer.getPdfInfo(pdfFile.path);
      if (rawPdfInfo == null) {
        print("❌ Failed to get PDF info");
        return [];
      }

      final pageCount = rawPdfInfo['pageCount'] as int;
      final List<Map<String, dynamic>> pages =
          (rawPdfInfo['pages'] as List<dynamic>).cast<Map<String, dynamic>>();
      final Map<String, dynamic>? metadata =
          rawPdfInfo['metadata'] as Map<String, dynamic>?;
      final bool hasAnnotations =
          rawPdfInfo['hasAnnotations'] as bool? ?? false;

      print("📄 PDF loaded with $pageCount pages");
      print("📝 PDF has annotations: $hasAnnotations");
      if (metadata != null && metadata.isNotEmpty) {
        print("📝 PDF metadata: $metadata");
      }

      if (pageCount == 0) {
        print("⚠️ PDF has no pages, returning empty list");
        return [];
      }

      // Get device screen width for scaling - SAFELY
      double screenWidth = 800.0; // Default fallback value
      double pixelRatio = 2.0;

      // Check if context is valid and has MediaQuery before using it
      if (context.mounted) {
        try {
          // Check if MediaQuery is available in this context
          if (MediaQuery.maybeOf(context) != null) {
            final mediaQuery = MediaQuery.of(context);
            screenWidth = mediaQuery.size.width;
            pixelRatio = mediaQuery.devicePixelRatio;
          }
        } catch (e) {
          // If there's an error accessing MediaQuery, use the default
          print("⚠️ Could not access MediaQuery, using default width: $e");
        }
      }

      const double qualityMultiplier = 3.0;

      // For each page, render with native method
      for (int i = 0; i < pageCount; i++) {
        try {
          print("🔍 Processing page ${i + 1}");

          final pageInfo = pages[i];
          final originalWidth = pageInfo['width'] as int;
          final originalHeight = pageInfo['height'] as int;
          final aspectRatio = originalWidth / originalHeight;
          final bool pageHasAnnotations =
              pageInfo['hasAnnotations'] as bool? ?? false;

          print(
              "📏 Original PDF dimensions: $originalWidth x $originalHeight, aspect ratio: $aspectRatio");
          if (pageHasAnnotations) {
            print("📝 Page ${i + 1} has annotations");
          }

          // Calculate render dimensions that preserve aspect ratio
          final renderWidth =
              (screenWidth * pixelRatio * qualityMultiplier).toInt();
          final renderHeight = (renderWidth / aspectRatio).toInt();

          print(
              "🖼️ Rendering at $renderWidth x $renderHeight for higher quality");

          // Render page using native method
          final imageBytes = await NativePdfRenderer.renderPdfPage(
            filePath: pdfFile.path,
            pageNumber: i,
            width: renderWidth,
            height: renderHeight,
          );

          // Get annotations for this page if available

          if (imageBytes != null) {
            // Create image widget from bytes
            final imageWidget = Image.memory(
              imageBytes,
              fit: BoxFit.contain,
              gaplessPlayback: true,
            );

            // Create PdfPageData
            final pageData = PdfPageData(
              image: imageWidget,
              originalSize:
                  Size(originalWidth.toDouble(), originalHeight.toDouble()),
              documentIndex: documentIndex,
              pageIndex: i,
            );

            pdfPageDataList.add(pageData);
          } else {
            print("⚠️ Failed to render page ${i + 1} natively");

            // Create placeholder if rendering fails
            final placeholderWidget = Image.asset(
              'assets/images/pdf_placeholder.png',
              fit: BoxFit.contain,
            );

            final pageData = PdfPageData(
              image: placeholderWidget,
              originalSize:
                  Size(originalWidth.toDouble(), originalHeight.toDouble()),
              documentIndex: documentIndex,
              pageIndex: i,
            );

            pdfPageDataList.add(pageData);
          }
        } catch (e, stackTrace) {
          print("❌ Error processing page ${i + 1}: $e");
          print(stackTrace.toString());
        }
      }

      // Clean up the temporary file
      try {
        if (await pdfFile.exists()) {
          await pdfFile.delete();
          print("🧹 Temporary PDF file deleted");
        }
      } catch (e) {
        print("⚠️ Could not delete temporary file: $e");
      }
    } catch (e, stackTrace) {
      print("❌ Critical error in PDF conversion: $e");
      print(stackTrace.toString());
    }

    print(
        "✅ PDF to PdfPageData conversion completed. Total pages: ${pdfPageDataList.length}");
    return pdfPageDataList;
  }

  Future<List<XFile>> pickImages() async {
    final ImagePicker picker = ImagePicker();
    try {
      final List<XFile> images = await picker.pickMultiImage(
        imageQuality: 90,
      );
      return images;
    } catch (e) {
      print('Error picking images: $e');
      return [];
    }
  }

  Future<File> imagesToPdf(List<XFile> images) async {
    final pdf = pw.Document();

    // Convert each image to a PDF page
    for (var img in images) {
      final imageData = await img.readAsBytes();
      final image = pw.MemoryImage(imageData);

      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Center(
              child: pw.Image(image),
            );
          },
        ),
      );
    }

    // Generate a unique file name using the current timestamp
    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String fileName = 'pdf_$timestamp.pdf';

    // Get the directory to save the PDF
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';

    // Write the PDF to a file
    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  Future<List<PlatformFile>> pickDocumentsFromDevice({
    bool allowMultiple = true,
    List<String> allowedExtensions = const ['pdf'],
  }) async {
    final fileUtils = FileUtils();

    final result = await FilePicker.platform.pickFiles(
      allowMultiple: allowMultiple,
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
      withData: true,
    );

    if (result != null) {
      final validFiles = <PlatformFile>[];

      for (final file in result.files) {
        final fileSizeMB = fileUtils.getFileSizeInMB(file);
        if (fileSizeMB > FileUtils.maxSizeInMB) {
          throw Exception(
              'File "${file.name}" is ${fileSizeMB.toStringAsFixed(2)}MB. Maximum allowed size is 15MB.');
        }
        validFiles.add(file);
      }
      return validFiles;
    }
    return [];
  }

  static String timeAgo(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return "${difference.inMinutes} mins ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hours ago";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} days ago";
    } else {
      return DateFormat('MMM d, yyyy • HH:mm:ss')
          .format(time); // Full formatted time
    }
  }

  static String getInitials(String name) {
    print('name - $name');
    if (name.trim().isEmpty) return "";

    // Filter out empty strings after splitting
    List<String> nameParts =
        name.trim().split(" ").where((part) => part.isNotEmpty).toList();
    if (nameParts.isEmpty) return "";

    // Get first letter of first name
    String firstInitial = nameParts[0].isNotEmpty ? nameParts[0][0] : "";

    // Get first letter of second name (if it exists)
    // Otherwise, get second letter of first name (if it exists)
    String secondInitial = "";
    if (nameParts.length > 1 && nameParts[1].isNotEmpty) {
      secondInitial = nameParts[1][0];
    } else if (nameParts[0].length > 1) {
      secondInitial = nameParts[0][1];
    }

    return (firstInitial + secondInitial).toUpperCase();
  }

  /// Converts any Map to Map<String, dynamic> with proper type conversion
  static Map<String, dynamic> normalizeJson(Map<dynamic, dynamic> json) {
    final Map<String, dynamic> normalized = {};
    json.forEach((key, value) {
      if (value is Map) {
        normalized[key.toString()] = normalizeJson(value);
      } else if (value is List) {
        normalized[key.toString()] = value.map((item) {
          if (item is Map) {
            return normalizeJson(item);
          }
          return item;
        }).toList();
      } else {
        normalized[key.toString()] = value;
      }
    });
    return normalized;
  }

  /// Gets a value from JSON with case-insensitive key matching and format handling
  static T? getValue<T>(
    Map<String, dynamic> json,
    String camelCaseKey, {
    String? responseKey, // Optional key to get nested response object
    bool handleNested = true, // Whether to handle nested objects
  }) {
    // If responseKey is provided, get the nested response object
    final data = responseKey != null && json.containsKey(responseKey)
        ? json[responseKey] as Map<String, dynamic>
        : json;

    // Convert to PascalCase
    String toPascalCase(String input) {
      return input.split(RegExp(r'(?=[A-Z])')).map((word) {
        if (word.isEmpty) return '';
        return word[0].toUpperCase() + word.substring(1);
      }).join('');
    }

    // Generate all possible key variations
    final possibleKeys = [
      // Original camelCase
      camelCaseKey,

      // PascalCase
      toPascalCase(camelCaseKey),

      // With underscore before capital letters
      camelCaseKey
          .replaceAllMapped(RegExp(r'[A-Z]'), (match) => '_${match.group(0)}')
          .toUpperCase(),

      // Remove underscores and try PascalCase
      camelCaseKey.replaceAll('_', ''),

      // Original key but uppercase
      camelCaseKey.toUpperCase(),

      // Handle special cases for common patterns
      'Is${toPascalCase(camelCaseKey)}', // For boolean fields
      'Has${toPascalCase(camelCaseKey)}', // For boolean fields
    ];

    // Try all possible keys
    for (final key in possibleKeys) {
      if (data.containsKey(key)) {
        final value = data[key];

        // Handle nested objects if required
        if (handleNested && value is Map && T.toString().contains('Map')) {
          return normalizeJson(value) as T?;
        }

        return value as T?;
      }
    }

    // If still not found, try case-insensitive search
    final lowerCaseKey = camelCaseKey.toLowerCase();
    final matchingKey = data.keys.firstWhere(
      (k) =>
          k.toLowerCase().replaceAll('_', '') ==
          lowerCaseKey.replaceAll('_', ''),
      orElse: () => camelCaseKey,
    );

    final value = data[matchingKey];
    if (handleNested && value is Map && T.toString().contains('Map')) {
      return normalizeJson(value) as T?;
    }

    return value as T?;
  }

  static String sanitizeFileName(String fileName) {
    // Remove or replace special characters with an underscore
    return fileName.replaceAll(RegExp(r'[^\w\-.]'), '_');
  }

  static String? formatDocumentDateTime(String? dateTimeStr) {
    if (dateTimeStr == null) return null;
    try {
      final date = DateTime.parse(dateTimeStr);
      // Format: "May 23, 2024 • 12:30:24"
      final month = _getMonthName(date.month);
      return '$month ${date.day}, ${date.year} • ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}';
    } catch (e) {
      print('Error formatting date: $e');
      return dateTimeStr;
    }
  }

  static String _getMonthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  static Map<String, String> parseUserEmail(String? userEmail) {
    if (userEmail == null || !userEmail.contains(',')) {
      return {'name': '', 'email': ''};
    }
    final parts = userEmail.split(',');
    return {
      'name': parts[0].trim(),
      'email': parts[1].trim(),
    };
  }

  static String formatIPAddress(String? ipAddress) {
    return ipAddress ?? '';
  }

  static Future<Directory> getAppropriateDirectory() async {
    if (Platform.isIOS) {
      return await getApplicationDocumentsDirectory();
    } else if (Platform.isAndroid) {
      final downloadsDir = Directory('/storage/emulated/0/Download');

      if (await downloadsDir.exists()) {
        return downloadsDir;
      }

      final externalDir = await getExternalStorageDirectory();
      if (externalDir != null) {
        return externalDir;
      }

      return await getApplicationDocumentsDirectory();
    } else {
      return await getApplicationDocumentsDirectory();
    }
  }

  static String getCountryCode(String number) {
    if (number.startsWith('+') && number.contains(' ')) {
      return number.split(' ')[0];
    }
    return '+91'; // Default to India if no country code found
  }

  static String getCountryIsoCode(String dialCode) {
    // Comprehensive map of dial codes to ISO codes
    const dialCodeToIso = {
      '+1': 'US', // United States/Canada
      '+7': 'RU', // Russia
      '+20': 'EG', // Egypt
      '+27': 'ZA', // South Africa
      '+30': 'GR', // Greece
      '+31': 'NL', // Netherlands
      '+32': 'BE', // Belgium
      '+33': 'FR', // France
      '+34': 'ES', // Spain
      '+36': 'HU', // Hungary
      '+39': 'IT', // Italy
      '+40': 'RO', // Romania
      '+41': 'CH', // Switzerland
      '+43': 'AT', // Austria
      '+44': 'GB', // United Kingdom
      '+45': 'DK', // Denmark
      '+46': 'SE', // Sweden
      '+47': 'NO', // Norway
      '+48': 'PL', // Poland
      '+49': 'DE', // Germany
      '+51': 'PE', // Peru
      '+52': 'MX', // Mexico
      '+53': 'CU', // Cuba
      '+54': 'AR', // Argentina
      '+55': 'BR', // Brazil
      '+56': 'CL', // Chile
      '+57': 'CO', // Colombia
      '+58': 'VE', // Venezuela
      '+60': 'MY', // Malaysia
      '+61': 'AU', // Australia
      '+62': 'ID', // Indonesia
      '+63': 'PH', // Philippines
      '+64': 'NZ', // New Zealand
      '+65': 'SG', // Singapore
      '+66': 'TH', // Thailand
      '+81': 'JP', // Japan
      '+82': 'KR', // South Korea
      '+84': 'VN', // Vietnam
      '+86': 'CN', // China
      '+90': 'TR', // Turkey
      '+91': 'IN', // India
      '+92': 'PK', // Pakistan
      '+93': 'AF', // Afghanistan
      '+94': 'LK', // Sri Lanka
      '+95': 'MM', // Myanmar
      '+98': 'IR', // Iran
      '+212': 'MA', // Morocco
      '+213': 'DZ', // Algeria
      '+216': 'TN', // Tunisia
      '+218': 'LY', // Libya
      '+220': 'GM', // Gambia
      '+221': 'SN', // Senegal
      '+233': 'GH', // Ghana
      '+234': 'NG', // Nigeria
      '+237': 'CM', // Cameroon
      '+251': 'ET', // Ethiopia
      '+254': 'KE', // Kenya
      '+255': 'TZ', // Tanzania
      '+256': 'UG', // Uganda
      '+260': 'ZM', // Zambia
      '+263': 'ZW', // Zimbabwe
      '+351': 'PT', // Portugal
      '+352': 'LU', // Luxembourg
      '+353': 'IE', // Ireland
      '+354': 'IS', // Iceland
      '+355': 'AL', // Albania
      '+356': 'MT', // Malta
      '+357': 'CY', // Cyprus
      '+358': 'FI', // Finland
      '+359': 'BG', // Bulgaria
      '+370': 'LT', // Lithuania
      '+371': 'LV', // Latvia
      '+372': 'EE', // Estonia
      '+373': 'MD', // Moldova
      '+374': 'AM', // Armenia
      '+375': 'BY', // Belarus
      '+376': 'AD', // Andorra
      '+377': 'MC', // Monaco
      '+378': 'SM', // San Marino
      '+380': 'UA', // Ukraine
      '+381': 'RS', // Serbia
      '+382': 'ME', // Montenegro
      '+385': 'HR', // Croatia
      '+386': 'SI', // Slovenia
      '+387': 'BA', // Bosnia and Herzegovina
      '+420': 'CZ', // Czech Republic
      '+421': 'SK', // Slovakia
      '+423': 'LI', // Liechtenstein
      '+501': 'BZ', // Belize
      '+502': 'GT', // Guatemala
      '+503': 'SV', // El Salvador
      '+504': 'HN', // Honduras
      '+505': 'NI', // Nicaragua
      '+506': 'CR', // Costa Rica
      '+507': 'PA', // Panama
      '+591': 'BO', // Bolivia
      '+593': 'EC', // Ecuador
      '+595': 'PY', // Paraguay
      '+598': 'UY', // Uruguay
      '+673': 'BN', // Brunei
      '+852': 'HK', // Hong Kong
      '+853': 'MO', // Macau
      '+855': 'KH', // Cambodia
      '+856': 'LA', // Laos
      '+880': 'BD', // Bangladesh
      '+886': 'TW', // Taiwan
      '+960': 'MV', // Maldives
      '+961': 'LB', // Lebanon
      '+962': 'JO', // Jordan
      '+963': 'SY', // Syria
      '+964': 'IQ', // Iraq
      '+965': 'KW', // Kuwait
      '+966': 'SA', // Saudi Arabia
      '+967': 'YE', // Yemen
      '+968': 'OM', // Oman
      '+971': 'AE', // United Arab Emirates
      '+972': 'IL', // Israel
      '+973': 'BH', // Bahrain
      '+974': 'QA', // Qatar
      '+975': 'BT', // Bhutan
      '+976': 'MN', // Mongolia
      '+977': 'NP', // Nepal
      '+992': 'TJ', // Tajikistan
      '+993': 'TM', // Turkmenistan
      '+994': 'AZ', // Azerbaijan
      '+995': 'GE', // Georgia
      '+996': 'KG', // Kyrgyzstan
      '+998': 'UZ', // Uzbekistan
    };
    return dialCodeToIso[dialCode] ?? 'IN'; // Default to IN if not found
  }

  // Helper method to validate base64 string
  bool isValidBase64(String str) {
    print('base64 - $str');
    try {
      if (str.isEmpty) return false;
      if (str.length % 4 != 0) return false;

      final decoded = base64Decode(str);
      if (decoded.isEmpty) return false;

      // Check for PDF magic number (%PDF-)
      if (decoded.length < 5) return false;
      final header = String.fromCharCodes(decoded.take(5));
      if (!header.startsWith('%PDF-')) {
        print('❌ Invalid PDF header: $header');
        return false;
      }

      return true;
    } catch (e) {
      print('❌ Base64 validation error: $e');
      return false;
    }
  }

  static String cleanUrl(String url) {
    final regex = RegExp(r'^(https?:\/\/)([^\/]+)\/\/(.*)');
    return url.replaceAllMapped(regex, (match) {
      return '${match.group(1)}${match.group(2)}/${match.group(3)}';
    });
  }

  // Alternative implementation using memory compression if the file approach doesn't work
  static Future<Uint8List> compressImageDataInMemory(
      Uint8List imageData, double targetKB) async {
    try {
      // Start with 90% quality
      int quality = 90;
      Uint8List compressedData = imageData;

      // Compress in steps, reducing quality until we get under the target size
      while (compressedData.length / 1024 > targetKB && quality > 10) {
        try {
          final result = await FlutterImageCompress.compressWithList(
            imageData,
            quality: quality,
            format: CompressFormat.png,
          );

          compressedData = result;

          // Reduce quality for next iteration if still too large
          quality -= 10;
        } catch (e) {
          print('Error in memory compression loop: $e');
          break; // Exit if compression fails
        }
      }

      return compressedData;
    } catch (e) {
      print('Error compressing image in memory: $e');
      return imageData; // Return original if compression fails
    }
  }
}
