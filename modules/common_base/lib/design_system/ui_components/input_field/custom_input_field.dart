import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomInputField extends StatefulWidget {
  const CustomInputField({
    super.key,
    this.hintText,
    this.controller,
    this.iconPath,
    this.suffixIconPath,
    this.obscureText,
    this.borderRadius = 12,
    this.onSuffixIconTapped,
    this.dropdownItemsImages,
    this.onDropdownChanged,
    this.selectedImagePath,
    this.dropdownArrowIconPath,
    this.inputFormatters,
    this.imagePath,
    this.borderColor,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 18,
    ),
    this.maxLength,
    this.hintTextStyle,
    this.textStyle,
    this.textInputType = TextInputType.text,
    this.isEnabled = true,
    this.textAlign = TextAlign.start,
  });

  final SvgGenImage? iconPath;
  final SvgGenImage? suffixIconPath;
  final String? hintText;
  final bool? obscureText;
  final double borderRadius;
  final TextEditingController? controller;
  final VoidCallback? onSuffixIconTapped;
  final List<SvgGenImage>? dropdownItemsImages;
  final SvgGenImage? selectedImagePath;
  final ValueChanged<SvgGenImage?>? onDropdownChanged;
  final SvgGenImage? dropdownArrowIconPath;
  final EdgeInsets contentPadding;
  final int? maxLength;
  final TextStyle? hintTextStyle;
  final bool isEnabled;
  final TextAlign textAlign;
  final TextStyle? textStyle;
  final TextInputType textInputType;
  final Color? borderColor;
  final List<TextInputFormatter>? inputFormatters;
  final AssetGenImage? imagePath;

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  late FocusNode focusNode;
  final ValueNotifier<bool> isFocusedNotifier = ValueNotifier(false);
  final ValueNotifier<bool> hasTextNotifier = ValueNotifier(false);
  VoidCallback? _textControllerListener;
  late bool? obscureText;
  @override
  void initState() {
    super.initState();
    focusNode = FocusNode();
    focusNode.addListener(_handleFocusChange);
    addTextControllerListener();
    obscureText = widget.obscureText;
  }

  @override
  void dispose() {
    removeTextControllerListener();
    focusNode.removeListener(_handleFocusChange);
    focusNode.dispose();
    isFocusedNotifier.dispose();
    hasTextNotifier.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    isFocusedNotifier.value = focusNode.hasFocus;
  }

  void addTextControllerListener() {
    final controller = widget.controller;
    if (controller != null) {
      _textControllerListener = () {
        hasTextNotifier.value = controller.text.isNotEmpty;
      };
      final listener = _textControllerListener;
      if (listener != null) {
        controller.addListener(listener);
      }
    }
  }

  void removeTextControllerListener() {
    final controller = widget.controller;
    final listener = _textControllerListener;
    if (controller != null && listener != null) {
      controller.removeListener(listener);
    }
  }

  Color? getIconColor({
    required BuildContext context,
    required bool isFocused,
    required bool hasText,
  }) {
    final themeInputField = context.themes.colors.inputField;

    if (isFocused) {
      return themeInputField.iconActive;
    } else if (hasText) {
      return themeInputField.iconNotEmptyField;
    } else {
      return themeInputField.iconEmptyField;
    }
  }

  Color? getBGColor({
    required bool isFocused,
    required BuildContext context,
  }) {
    final themeInputField = context.themes.colors.inputField;

    return !isFocused ? themeInputField.bgNotActive : themeInputField.bgActive;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final themeInputField = theme.colors.inputField;
    final themeTextStyle = theme.textStyles;
    final bMBody14 = themeTextStyle.body.bMBody14;
    final hintTextStyle = widget.hintTextStyle ??
        bMBody14.copyWith(
          color: DmttThemeColors.greyScale500,
        );
    final textStyle = widget.textStyle ?? themeTextStyle.body.sbMBody14;

    return ValueListenableBuilder<bool>(
      valueListenable: isFocusedNotifier,
      builder: (
        context,
        isFocused,
        _,
      ) {
        final image = widget.imagePath;
        return ValueListenableBuilder<bool>(
          valueListenable: hasTextNotifier,
          builder: (
            context,
            hasText,
            _,
          ) {
            return TextField(
              textAlign: widget.textAlign,
              controller: widget.controller,
              keyboardType: widget.textInputType == TextInputType.text
                  ? null
                  : TextInputType.number,
              focusNode: focusNode,
              style: textStyle,
              obscureText: obscureText == true,
              enableSuggestions: false,
              autocorrect: false,
              maxLength: widget.maxLength,
              inputFormatters: widget.inputFormatters,
              decoration: InputDecoration(
                enabled: widget.isEnabled,
                counterText: '',
                contentPadding: widget.contentPadding,
                filled: true,
                fillColor: getBGColor(isFocused: isFocused, context: context),
                prefixIcon: (widget.iconPath != null ||
                        widget.dropdownItemsImages != null ||
                        image != null)
                    ? Center(
                        widthFactor: 1.0,
                        child: PrefixIconWidget(
                          dropdownArrowIconPath: widget.dropdownArrowIconPath,
                          dropdownItemsImages: widget.dropdownItemsImages,
                          getIconColor: () => getIconColor(
                            context: context,
                            hasText: hasText,
                            isFocused: isFocused,
                          ),
                          imagePath: image,
                          iconPath: widget.iconPath,
                          onDropdownChanged: widget.onDropdownChanged,
                          selectedImagePath: widget.selectedImagePath,
                          hasText: hasTextNotifier.value,
                        ),
                      )
                    : null,
                suffixIcon: SuffixIconWidget(
                  suffixIconPath: widget.suffixIconPath,
                  obscureText: obscureText,
                  isFocused: isFocused,
                  hasText: hasText,
                  onSuffixIconTapped: () {
                    if (obscureText != null) {
                      setState(() {
                        obscureText = !(obscureText ?? true);
                      });
                    }
                  },
                  getIconFunction: () => getIconColor(
                    context: context,
                    isFocused: isFocused,
                    hasText: hasText,
                  ),
                ),
                hintText: widget.hintText,
                hintStyle: hintTextStyle,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: themeInputField.borderActive,
                  ),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color:
                        widget.borderColor ?? themeInputField.borderNotActive,
                  ),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: themeInputField.borderNotActive,
                  ),
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
