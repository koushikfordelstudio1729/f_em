import 'dart:convert';
import 'dart:math';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../domain/entities/draggable_element_entity.dart';

class PlaceholderContentWidget extends ConsumerWidget {
  final PlaceholderType type;
  final bool hasSignature;
  final SignatureType userSignatureVersion;
  final String? base64Signature;
  final double scale;
  final double scaledWidth;
  final double scaledHeight;
  final ParticipantEntity? participant;
  final DraggableElementEntity element;
  final bool signatureNeeded;

  const PlaceholderContentWidget({
    super.key,
    required this.type,
    required this.hasSignature,
    required this.userSignatureVersion,
    this.base64Signature,
    required this.scale,
    required this.scaledWidth,
    required this.scaledHeight,
    this.participant,
    required this.element,
    required this.signatureNeeded,
  });

  String _getElementLabel(
      PlaceholderType type, WidgetRef ref, bool isCurrentUser) {
    if (element.data != null && element.data!.isNotEmpty) {
      return element.data!;
    }

    final currentUser = ref.watch(authProvider).user;

    final name = isCurrentUser ? currentUser?.name : 'Name';
    final email = isCurrentUser ? currentUser?.email : 'Email';
    final department = isCurrentUser
        ? currentUser?.profileDetailsEntity?.department
        : "Department";
    final designation = isCurrentUser
        ? currentUser?.profileDetailsEntity?.designation
        : "Designation";

    switch (type) {
      case PlaceholderType.signature:
        return "Add a signature";
      case PlaceholderType.name:
        return name ?? "Name";
      case PlaceholderType.designation:
        return designation ?? "Designation";
      case PlaceholderType.department:
        // return department ?? "Department";
        return "Department";
      case PlaceholderType.mobile:
        return participant?.mobile ?? "Mobile number";
      case PlaceholderType.email:
        return email ?? "Email";
      case PlaceholderType.idNumber:
        return "Identification number";
      case PlaceholderType.textbox:
        return "";
      case PlaceholderType.checkbox:
        return "Checkbox";
      case PlaceholderType.radio:
        return "Radio Button";
      case PlaceholderType.initials:
        return "Initials";
      case PlaceholderType.photo:
        return "Photo";
      case PlaceholderType.stamp:
        return "Stamp";
      case PlaceholderType.qrCode:
        return "QR code";
      case PlaceholderType.qrDisclaimer:
        return "This is QR Disclaimer";
      default:
        return "Unknown";
    }
  }

  static const Map<String, Color> fontColorMap = {
    'red': Colors.red,
    'green': Colors.green,
    'yellow': Colors.yellow,
    'black': Colors.black,
    'white': Colors.white,
    'purple': Colors.purple,
    'pink': Color(0xFFFC0FC0),
    'maroon': Color(0xFF800000),
  };

  Widget _buildSignaturePlaceholder({
    required bool isCurrentUser,
    required bool isExternal,
    required WidgetRef ref,
    required bool signatureNeeded,
  }) {
    final signatureState = ref.watch(signatureProvider);

    final signedByTextStyle = TextStyle(
      color: AppColors.brandNeutral600,
      fontSize: 8 * scale,
      fontWeight: FontWeight.w500,
      height: 1.4,
      fontFamily: element.font,
      letterSpacing: -0.41,
    );

    final nameTextStyle = TextStyle(
      color: const Color.fromRGBO(0, 0, 0, 1),
      fontSize: 10 * scale,
      fontWeight: FontWeight.w500,
      height: 1.4,
      fontFamily: element.font ?? 'Arial',
      letterSpacing: -0.41,
    );

    final emailTextStyle = TextStyle(
      color: const Color(0xFF475467),
      fontSize: 9 * scale,
      fontWeight: FontWeight.w400,
      height: 1.4,
    );

    if (isCurrentUser && hasSignature) {
      Widget signatureContent;

      if (userSignatureVersion == SignatureType.eSignature &&
          base64Signature != null) {
        signatureContent = Container(
          width: scaledWidth - 16,
          height: scaledHeight > 24
              ? scaledHeight - 24
              : 24, // Ensure positive height
          child: Image.memory(
            base64Decode(base64Signature!),
            fit: BoxFit.fill,
            gaplessPlayback: true,
          ),
        );
      } else if (userSignatureVersion == SignatureType.v2 ||
          userSignatureVersion == SignatureType.v3) {
        if (signatureState.showVisualAppearence && base64Signature != null) {
          signatureContent = Container(
            width: scaledWidth - 16,
            height: scaledHeight > 24
                ? scaledHeight - 24
                : 24, // Ensure positive height
            child: Image.memory(
              base64Decode(base64Signature!),
              fit: BoxFit.fill,
              gaplessPlayback: true,
            ),
          );
        } else {
          signatureContent = Container(
            width: scaledWidth - 16,
            height: scaledHeight > 24
                ? scaledHeight - 24
                : 24, // Ensure positive height
            child: Image.asset(
              userSignatureVersion == SignatureType.v2
                  ? AppImages.aadharV2Badge
                  : AppImages.v3Badge,
              fit: BoxFit.contain,
            ),
          );
        }
      } else {
        return _buildUnsignedContent(
            isCurrentUser, signatureNeeded, nameTextStyle, emailTextStyle);
      }

      return Container(
        height: max(scaledHeight * 0.7, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(child: signatureContent),
            const SizedBox(height: 4),
            Text(
              'Signed by ${participant?.name ?? 'Name'}',
              style: signedByTextStyle,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ],
        ),
      );
    }
    return _buildUnsignedContent(
        isCurrentUser, signatureNeeded, nameTextStyle, emailTextStyle);
  }

  Widget _buildUnsignedContent(bool isCurrentUser, bool signatureNeeded,
      TextStyle nameTextStyle, TextStyle emailTextStyle) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isCurrentUser && signatureNeeded)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppIcons.signatureLine,
                width: 14 * scale,
                height: 14 * scale,
                colorFilter: const ColorFilter.mode(
                  Color.fromRGBO(0, 0, 0, 1),
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  "Add a signature",
                  style: nameTextStyle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        if (isCurrentUser && signatureNeeded) const SizedBox(height: 2),
        if (!(isCurrentUser && signatureNeeded))
          Text(
            participant?.name ?? 'Name',
            style: nameTextStyle,
            overflow: TextOverflow.ellipsis,
          ),
        if (!(isCurrentUser && signatureNeeded)) const SizedBox(height: 2),
        // if (!(isCurrentUser && signatureNeeded))
        Text(
          participant?.email ?? 'Email',
          style: emailTextStyle,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildMobileNumberContent(BuildContext context, String number) {
    final countryCode = Utils.getCountryCode(number);
    final phoneNumber = number.substring(countryCode.length).trim();
    final countryIso = Utils.getCountryIsoCode(countryCode);

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          margin:
              const EdgeInsets.only(right: 4), // Adjust the spacing if needed
          constraints: BoxConstraints(
              maxWidth: 26 * scale, maxHeight: 14 * scale), // Limit flag size
          child: CountryCodePicker(
            onChanged: (_) {}, // Read-only
            initialSelection: countryIso,
            showFlag: true,
            showFlagMain: true,
            showCountryOnly: true,
            showOnlyCountryWhenClosed: false,
            showFlagDialog: false,
            hideMainText: true, // Ensure only the flag is visible
            showDropDownButton: false,
            flagWidth: 10 * scale, // Reduce the flag size further
            padding: EdgeInsets.zero, // Remove unnecessary padding
            dialogItemPadding: EdgeInsets.zero, // Remove dialog padding
            searchPadding: EdgeInsets.zero, // Remove search padding
            enabled: false, // Make it non-interactive
            builder: (CountryCode? countryCode) {
              return Container(
                constraints:
                    BoxConstraints(maxWidth: 13 * scale), // Constrain width
                child: countryCode != null
                    ? Image.asset(
                        countryCode.flagUri!, // Ensure the flag is displayed
                        package: 'country_code_picker', // Use correct package
                        width: 9 * scale, // Set flag size
                        fit: BoxFit.cover,
                      )
                    : const SizedBox.shrink(),
              );
            },
          ),
        ),
        Flexible(
          child: Text(
            phoneNumber, // Only display the phone number part
            style: TextStyle(
              color: fontColorMap[element.fontColor?.toLowerCase()] ??
                  Colors.black,
              fontSize: (element.fontSize ?? 7) * scale,
              fontWeight:
                  element.isBold == true ? FontWeight.bold : FontWeight.w500,
              fontStyle: element.isItalic == true
                  ? FontStyle.italic
                  : FontStyle.normal,
              height: 1.4,
              fontFamily: element.font ?? 'Arial',
              letterSpacing: -0.41,
            ),
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        ),
      ],
    );
  }

  Widget _buildInitialsPlaceholder({
    required bool isCurrentUser,
    required BuildContext context,
    required WidgetRef ref,
  }) {
    final initialsData = ref.watch(signatureProvider).userInitials;
    final hasInitials = initialsData != null;

    if (hasInitials && isCurrentUser) {
      return Image.memory(
        base64Decode(initialsData),
        width: scaledWidth * 0.3,
        fit: BoxFit.contain,
        gaplessPlayback: true,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AppIcons.signatureLine,
          width: 14 * scale,
          height: 14 * scale,
          colorFilter: const ColorFilter.mode(
            Color.fromRGBO(0, 0, 0, 1),
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            isCurrentUser ? "Add initials" : participant?.name ?? "Initials",
            style: TextStyle(
              color: const Color.fromRGBO(0, 0, 0, 1),
              fontSize: 10 * scale,
              fontWeight: FontWeight.w500,
              height: 1.4,
              fontFamily: element.font,
              letterSpacing: -0.41,
            ),
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(authProvider).user;
    ref.watch(documentPreviewPageProvider.notifier);
    ref.watch(documentSigningPageProvider);
    ref.watch(templatePageProvider);

    final isCurrentUser =
        participant?.name == "ME" || currentUser?.email == participant?.email;
    final isExternal = participant?.isExternal ?? false;

    return Container(
      alignment: Alignment.center,
      padding:
          const EdgeInsets.only(left: 4.0, right: 4.0, top: 0.0, bottom: 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (type == PlaceholderType.signature)
            _buildSignaturePlaceholder(
              isCurrentUser: isCurrentUser,
              isExternal: isExternal,
              ref: ref,
              signatureNeeded: signatureNeeded,
            )
          else if (type == PlaceholderType.initials)
            _buildInitialsPlaceholder(
              isCurrentUser: isCurrentUser,
              context: context,
              ref: ref,
            )
          else if (type == PlaceholderType.checkbox)
            SvgPicture.asset(
              element.isChecked == true
                  ? AppIcons.checkboxCheckedIcon
                  : AppIcons.checkboxUncheckedIcon,
              width: 12 * scale,
              height: 12 * scale,
            )
          else if (type == PlaceholderType.radio)
            SvgPicture.asset(
              element.isChecked == true
                  ? AppIcons
                      .radioButtonCheckedBlueIcon // Use checkedIcon if isChecked is true
                  : AppIcons.radioUncheckedIcon,
              width: 12 * scale,
              height: 12 * scale,
            )
          else if (type == PlaceholderType.photo)
            if (element.data == null)
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    AppIcons.photoAlbumIcon,
                    width: 14 * scale,
                    height: 14 * scale,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getElementLabel(type, ref, isCurrentUser),
                    style: TextStyle(
                      color: fontColorMap[element.fontColor?.toLowerCase()] ??
                          Colors.black,
                      fontSize: (element.fontSize ?? 7) * scale,
                      fontWeight: element.isBold == true
                          ? FontWeight.bold
                          : FontWeight.w500,
                      fontStyle: element.isItalic == true
                          ? FontStyle.italic
                          : FontStyle.normal,
                      height: 1.4,
                      fontFamily: element.font ?? 'Arial',
                      letterSpacing: -0.41,
                    ),
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                ],
              )
            else
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: scaledWidth - 8,
                  maxHeight: scaledHeight - 8,
                ),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Image.memory(
                      base64Decode(element.data!),
                      gaplessPlayback: true,
                    ),
                  ),
                ),
              )
          else if (type == PlaceholderType.mobile && element.data != null)
            _buildMobileNumberContent(
              context,
              _getElementLabel(type, ref, isCurrentUser),
            )
          else if (type == PlaceholderType.qrCode ||
              type == PlaceholderType.stamp)
            if (element.data == null)
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    type == PlaceholderType.qrCode
                        ? AppIcons.qrCodeIcon
                        : AppIcons.sealIcon,
                    width: 14 * scale,
                    height: 14 * scale,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getElementLabel(type, ref, isCurrentUser),
                    style: TextStyle(
                      // color: const Color.fromRGBO(0, 0, 0, 1),
                      color: fontColorMap[element.fontColor?.toLowerCase()] ??
                          Colors.black,
                      fontSize: (element.fontSize ?? 7) * scale,
                      fontWeight: element.isBold == true
                          ? FontWeight.bold
                          : FontWeight.w500,
                      fontStyle: element.isItalic == true
                          ? FontStyle.italic
                          : FontStyle.normal,
                      height: 1.4,
                      fontFamily: element.font ?? 'Arial',
                      letterSpacing: -0.41,
                    ),
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                ],
              )
            else
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: scaledWidth - 8,
                  maxHeight: scaledHeight - 8,
                ),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Image.memory(
                      base64Decode(element.data!),
                      gaplessPlayback: true,
                    ),
                  ),
                ),
              )
          // Image.memory(
          //   base64Decode(element.data!),
          //   width: scaledWidth * 0.5,
          //   fit: BoxFit.contain,
          //   gaplessPlayback: true,
          // )
          else
            Flexible(
              child: Text(
                _getElementLabel(type, ref, isCurrentUser),
                style: TextStyle(
                  color: fontColorMap[element.fontColor?.toLowerCase()] ??
                      Colors.black,
                  fontSize: (element.fontSize ?? 7) * scale,
                  fontWeight: element.isBold == true
                      ? FontWeight.bold
                      : FontWeight.w500,
                  fontStyle: element.isItalic == true
                      ? FontStyle.italic
                      : FontStyle.normal,
                  fontFamily: element.font ?? 'Arial',
                  letterSpacing: -0.41,
                ),
                overflow: TextOverflow.ellipsis, // Allow ellipsis overflow
                softWrap: false, // Prevent text wrapping
              ),
            )
        ],
      ),
    );
  }
}
