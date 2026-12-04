import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iatros_uikit/utils/spacing.dart';
import 'package:iatros_uikit/utils/ui_color.dart';
import 'package:iatros_uikit/utils/text_style.dart';
import 'package:iatros_uikit/models/input_type.dart';
import 'package:iatros_uikit/models/blood_type.dart';
import 'package:iatros_uikit/models/gender_type.dart';
import 'package:iatros_uikit/models/place_details.dart';
import 'package:iatros_uikit/utils/loading_overlay.dart';
import 'package:iatros_uikit/widgets/dropdown_widget.dart';
import 'package:iatros_uikit/widgets/base_card_widget.dart';
import 'package:iatros_uikit/widgets/text_input_widget.dart';
import 'package:iatros_uikit/components/inputs/focusable_resizable_input.dart';
import 'package:iatros_uikit/widgets/focusable_text_input_widget.dart';
import 'package:iatros_uikit/widgets/iatros_logo_widget.dart';
import 'package:iatros_uikit/widgets/icon_button_widget.dart';
import 'package:iatros_uikit/models/biological_sex_type.dart';
import 'package:iatros_uikit/extension/context_extension.dart';
import 'package:iatros_uikit/widgets/image_button_widget.dart';
import 'package:iatros_uikit/widgets/custom_floating_button.dart';
import 'package:iatros_uikit/widgets/custom_speed_dial_hild.dart';
import 'package:iatros_uikit/widgets/checkbox_input_widget.dart';
import 'package:iatros_uikit/widgets/currency_input_widget.dart';
import 'package:iatros_uikit/widgets/password_input_widget.dart';
import 'package:iatros_uikit/models/address_location_model.dart';
import 'package:iatros_uikit/models/medical_specialization.dart';
import 'package:iatros_uikit/widgets/primary_button_widget.dart';
import 'package:iatros_uikit/widgets/gender_selector_widget.dart';
import 'package:iatros_uikit/widgets/secondary_button_widget.dart';
import 'package:iatros_uikit/widgets/file_picker_input_widget.dart';
import 'package:iatros_uikit/widgets/date_picker_input_widget.dart';
import 'package:iatros_uikit/widgets/time_picker_input_widget.dart';
import 'package:iatros_uikit/widgets/background_example_widget.dart';
import 'package:iatros_uikit/widgets/image_picker_input_widget.dart';
import 'package:iatros_uikit/widgets/glassmorphism_card_widget.dart';
import 'package:iatros_uikit/components/inputs/resizable_input.dart';
import 'package:iatros_uikit/widgets/medical_background_widget.dart';
import 'package:iatros_uikit/widgets/blood_type_selector_widget.dart';
import 'package:iatros_uikit/widgets/chart_type_selector_widget.dart';
import 'package:iatros_uikit/widgets/text_input_popup_widget.dart';
import 'package:iatros_uikit/models/chart_template_model.dart';
import 'package:iatros_uikit/widgets/multi_select_dropdown_widget.dart';
import 'package:iatros_uikit/widgets/identification_selector_widget.dart';
import 'package:iatros_uikit/widgets/simple_medical_background_widget.dart';
import 'package:iatros_uikit/components/inputs/specialization_selector.dart';
import 'package:iatros_uikit/components/inputs/biological_sex_selector.dart';
import 'package:iatros_uikit/components/inputs/address_autocomplete_input.dart';
import 'package:simple_speed_dial/simple_speed_dial.dart';

class UiBackgrounds {
  Widget medicalBackground({
    Key? key,
    required Widget child,
    bool showBotanicalElements = true,
  }) =>
      UiMedicalBackground(
        key: key,
        showBotanicalElements: showBotanicalElements,
        child: child,
      );

  Widget simpleMedicalBackground({
    Key? key,
    required Widget child,
    bool showElements = true,
  }) =>
      UiSimpleMedicalBackground(
        key: key,
        showElements: showElements,
        child: child,
      );

  Widget backgroundExample({Key? key}) => UiBackgroundExample(key: key);
}

class UiButtons {
  Widget primaryButton({
    Key? key,
    required String label,
    required VoidCallback onPressed,
    double? width,
    double? height,
    bool isLoading = false,
    bool isDisabled = false,
  }) =>
      UiPrimaryButton(
        key: key,
        label: label,
        onPressed: onPressed,
        width: width,
        height: height,
        isLoading: isLoading,
        isDisabled: isDisabled,
      );

  Widget secondaryButton({
    Key? key,
    required String label,
    required VoidCallback onPressed,
    double? width,
    double? height,
    bool isLoading = false,
    bool isDisabled = false,
  }) =>
      UiSecondaryButton(
        key: key,
        label: label,
        onPressed: onPressed,
        width: width,
        height: height,
        isLoading: isLoading,
        isDisabled: isDisabled,
      );

  Widget iconButton({
    Key? key,
    required IconData icon,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isDisabled = false,
    Color? backgroundColor,
    Color? iconColor,
    double size = 24,
    String? tooltip,
  }) =>
      UiIconButton(
        key: key,
        icon: icon,
        onPressed: onPressed,
        isLoading: isLoading,
        isDisabled: isDisabled,
        backgroundColor: backgroundColor,
        iconColor: iconColor,
        size: size,
        tooltip: tooltip,
      );

  Widget imageButton({
    Key? key,
    required VoidCallback onTap,
    double size = 100,
    String? image,
    IconData? icon,
  }) =>
      UiImageButton(
        key: key,
        onTap: onTap,
        size: size,
        image: image ?? '',
        icon: icon,
      );

  Widget customFloatingButton({
    Key? key,
    required IconData icon,
    required List<SpeedDialChild> speedDialChildren,
  }) =>
      CustomFloatingButton(
        key: key,
        icon: icon,
        speedDialChildren: speedDialChildren,
      );

  SpeedDialChild customSpeedDial({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return customSpeedDialChild(
      icon,
      label,
      onPressed,
    );
  }
}

class UiCards {
  Widget baseCard({
    Key? key,
    required Widget child,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    Color? backgroundColor,
    double? elevation,
    BorderRadius? borderRadius,
    VoidCallback? onTap,
  }) =>
      UiBaseCard(
        key: key,
        padding: padding,
        margin: margin,
        backgroundColor: backgroundColor,
        elevation: elevation,
        borderRadius: borderRadius,
        onTap: onTap,
        child: child,
      );

  Widget glassmorphismCard({
    Key? key,
    required Widget child,
    double blur = 10.0,
    double opacity = 0.1,
    EdgeInsetsGeometry? padding,
    BorderRadius? borderRadius,
    Color? backgroundColor,
    BoxBorder? border,
  }) =>
      UiGlassmorphismCard(
        key: key,
        blur: blur,
        opacity: opacity,
        padding: padding,
        borderRadius: borderRadius,
        backgroundColor: backgroundColor,
        border: border,
        child: child,
      );
}

class UiInputs {
  Widget dropdown({
    Key? key,
    required List<String> items,
    required TextEditingController controller,
    String? value,
    ValueChanged<String?>? onChanged,
    VoidCallback? onFocus,
    String? hint,
    String? label,
    String? errorText,
    bool isRequired = false,
    InputType type = InputType.dark,
    double? width,
    FocusNode? focusNode,
  }) =>
      UiDropdown(
        key: key,
        items: items,
        value: value,
        onChanged: onChanged,
        controller: controller,
        onFocus: onFocus,
        hint: hint,
        label: label,
        errorText: errorText,
        isRequired: isRequired,
        type: type,
        width: width,
        focusNode: focusNode,
      );

  Widget textInput({
    Key? key,
    String? hint,
    String? label,
    int? maxLines,
    int? maxLength,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    VoidCallback? onTap,
    bool isRequired = false,
    bool isReadOnly = false,
    bool obscureText = false,
    bool semiObscureText = false,
    bool semiObscureTextStart = false,
    bool semiObscureTextEnd = false,
    TextInputType? keyboardType,
    ValueChanged<String>? onChanged,
    Iterable<String>? autofillHints,
    InputType type = InputType.dark,
    TextEditingController? controller,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) =>
      UiTextInput(
        key: key,
        hint: hint,
        type: type,
        label: label,
        onTap: onTap,
        maxLines: maxLines,
        maxLength: maxLength,
        validator: validator,
        errorText: errorText,
        onChanged: onChanged,
        controller: controller,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        isRequired: isRequired,
        isReadOnly: isReadOnly,
        obscureText: obscureText,
        keyboardType: keyboardType,
        autofillHints: autofillHints,
        semiObscureText: semiObscureText,
        semiObscureTextStart: semiObscureTextStart,
        semiObscureTextEnd: semiObscureTextEnd,
        inputFormatters: inputFormatters,
      );

  /// Input de texto para valores monetarios: mismo estilo que [textInput],
  /// con separador de miles automático y soporte de `prefixText`/`helperText`
  /// (que [textInput] no expone, solo `prefixIcon`).
  Widget currencyInput({
    Key? key,
    String? label,
    String? hint,
    String? helperText,
    String? errorText,
    String currencySymbol = '\$ ',
    bool isRequired = false,
    InputType type = InputType.dark,
    FocusNode? focusNode,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
  }) =>
      UiCurrencyInput(
        key: key,
        label: label,
        hint: hint,
        helperText: helperText,
        errorText: errorText,
        currencySymbol: currencySymbol,
        isRequired: isRequired,
        type: type,
        focusNode: focusNode,
        controller: controller,
        onChanged: onChanged,
        validator: validator,
      );

  /// Igual a [textInput] pero acepta un [focusNode] externo, para
  /// integrarlo a una cadena de foco explícita (p. ej. avanzar con Tab).
  Widget focusableTextInput({
    Key? key,
    String? hint,
    String? label,
    int? maxLines,
    int? maxLength,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    VoidCallback? onTap,
    FocusNode? focusNode,
    bool isRequired = false,
    bool isReadOnly = false,
    bool obscureText = false,
    TextInputType? keyboardType,
    ValueChanged<String>? onChanged,
    Iterable<String>? autofillHints,
    InputType type = InputType.dark,
    TextEditingController? controller,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) =>
      UiFocusableTextInput(
        key: key,
        hint: hint,
        type: type,
        label: label,
        onTap: onTap,
        focusNode: focusNode,
        maxLines: maxLines,
        maxLength: maxLength,
        validator: validator,
        errorText: errorText,
        onChanged: onChanged,
        controller: controller,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        isRequired: isRequired,
        isReadOnly: isReadOnly,
        obscureText: obscureText,
        keyboardType: keyboardType,
        autofillHints: autofillHints,
        inputFormatters: inputFormatters,
      );

  Widget passwordInput({
    Key? key,
    String? hint,
    String? label,
    InputType type = InputType.light,
    bool isRequired = false,
    String? errorText,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
    Iterable<String>? autofillHints,
  }) =>
      UiPasswordInput(
        key: key,
        hint: hint,
        label: label,
        type: type,
        isRequired: isRequired,
        errorText: errorText,
        controller: controller,
        onChanged: onChanged,
        validator: validator,
        autofillHints: autofillHints,
      );

  Widget resizableInput({
    Key? key,
    String? label,
    String? hintText,
    String? errorText,
    bool isRequired = false,
    required TextEditingController controller,
    int minLines = 5,
  }) =>
      ResizableInput(
        key: key,
        label: label,
        hintText: hintText,
        errorText: errorText,
        controller: controller,
        isRequired: isRequired,
        minLines: minLines,
      );

  /// Igual a [resizableInput] pero acepta un [focusNode] externo, para
  /// integrarlo a una cadena de foco explícita (p. ej. avanzar con Tab).
  Widget focusableResizableInput({
    Key? key,
    String? label,
    String? hintText,
    String? errorText,
    FocusNode? focusNode,
    bool isRequired = false,
    required TextEditingController controller,
    int minLines = 5,
  }) =>
      FocusableResizableInput(
        key: key,
        label: label,
        hintText: hintText,
        errorText: errorText,
        focusNode: focusNode,
        controller: controller,
        isRequired: isRequired,
        minLines: minLines,
      );

  Widget datePickerInput({
    Key? key,
    String? label,
    DateTime? firstDate,
    DateTime? lastDate,
    DateTime? initialDate,
    ValueNotifier<DateTime?>? selectedDateNotifier,
    ValueChanged<DateTime>? onDateSelected,
    bool isRequired = false,
    String? errorText,
    String? hintText,
    InputType type = InputType.dark,
  }) =>
      UiDatePickerInput(
        key: key,
        label: label,
        firstDate: firstDate,
        lastDate: lastDate,
        initialDate: initialDate,
        selectedDateNotifier: selectedDateNotifier,
        onDateSelected: onDateSelected,
        isRequired: isRequired,
        errorText: errorText,
        hintText: hintText,
        type: type,
      );

  Widget timePickerInput({
    Key? key,
    String? label,
    String? hintText,
    TimeOfDay? initialTime,
    ValueNotifier<TimeOfDay?>? selectedTimeNotifier,
    ValueChanged<TimeOfDay>? onTimeSelected,
    bool isRequired = false,
    String? errorText,
    InputType type = InputType.dark,
  }) =>
      UiTimePickerInput(
        key: key,
        label: label,
        hintText: hintText,
        initialTime: initialTime,
        selectedTimeNotifier: selectedTimeNotifier,
        onTimeSelected: onTimeSelected,
        isRequired: isRequired,
        errorText: errorText,
        type: type,
      );

  Widget identificationSelector({
    Key? key,
    ValueNotifier<String?>? selectedTypeNotifier,
    TextEditingController? numberController,
    ValueChanged<String?>? onTypeChanged,
    ValueChanged<String>? onNumberChanged,
    ValueChanged<String>? onSubmitted,
    String? errorText,
    bool isRequired = false,
    bool readOnly = false,
    InputType type = InputType.dark,
    bool useColumnLayout = false,
    required List<String> identificationList,
  }) =>
      UiIdentificationSelector(
        key: key,
        useColumnLayout: useColumnLayout,
        selectedTypeNotifier: selectedTypeNotifier,
        numberController: numberController,
        onTypeChanged: onTypeChanged,
        onNumberChanged: onNumberChanged,
        onSubmitted: onSubmitted,
        errorText: errorText,
        isRequired: isRequired,
        readOnly: readOnly,
        type: type,
        identificationList: identificationList,
      );

  Widget genderSelector({
    Key? key,
    ValueNotifier<Gender?>? selectedGenderNotifier,
    ValueChanged<Gender?>? onChanged,
    String? errorText,
    bool isRequired = false,
    InputType type = InputType.dark,
  }) =>
      UiGenderSelector(
        key: key,
        selectedGenderNotifier: selectedGenderNotifier,
        onChanged: onChanged,
        errorText: errorText,
        isRequired: isRequired,
        type: type,
      );

  Widget biologicalSexSelector({
    Key? key,
    ValueNotifier<BiologicalSexType?>? selectedBiologicalSexNotifier,
    ValueChanged<BiologicalSexType?>? onChanged,
    String? errorText,
    bool isRequired = false,
    InputType type = InputType.dark,
  }) =>
      BiologicalSexSelector(
        key: key,
        selectedBiologicalSexNotifier: selectedBiologicalSexNotifier,
        onChanged: onChanged,
        errorText: errorText,
        isRequired: isRequired,
        type: type,
      );

  Widget bloodTypeSelector({
    Key? key,
    ValueNotifier<BloodType?>? selectedBloodTypeNotifier,
    ValueChanged<BloodType?>? onChanged,
    String? errorText,
    bool isRequired = false,
    InputType type = InputType.dark,
  }) =>
      UiBloodTypeSelector(
        key: key,
        selectedBloodTypeNotifier: selectedBloodTypeNotifier,
        onChanged: onChanged,
        errorText: errorText,
        isRequired: isRequired,
        type: type,
      );

  Widget chartTypeSelector({
    Key? key,
    ValueNotifier<ChartTemplateType?>? selectedChartTypeNotifier,
    ValueChanged<ChartTemplateType?>? onChanged,
    String? errorText,
    bool isRequired = false,
    InputType type = InputType.dark,
  }) =>
      UiChartTypeSelector(
        key: key,
        selectedChartTypeNotifier: selectedChartTypeNotifier,
        onChanged: onChanged,
        errorText: errorText,
        isRequired: isRequired,
        type: type,
      );

  Widget imagePickerInput({
    Key? key,
    String? label,
    String? hint,
    String? errorText,
    dynamic selectedImage,
    required ValueChanged<dynamic> onImageSelected,
    bool isRequired = false,
    double? maxWidth,
    double? maxHeight,
    InputType type = InputType.dark,
  }) =>
      UiImagePickerInput(
        key: key,
        label: label,
        hint: hint,
        errorText: errorText,
        selectedImage: selectedImage,
        onImageSelected: onImageSelected,
        isRequired: isRequired,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        type: type,
      );

  Widget filePickerInput({
    Key? key,
    String? label,
    String? hint,
    String? errorText,
    dynamic selectedFile,
    required ValueChanged<dynamic> onFileSelected,
    bool isRequired = false,
    List<String>? allowedExtensions,
    String? fileName,
  }) =>
      UiFilePickerInput(
        key: key,
        label: label,
        hint: hint,
        errorText: errorText,
        selectedFile: selectedFile,
        onFileSelected: onFileSelected,
        isRequired: isRequired,
        allowedExtensions: allowedExtensions,
        fileName: fileName,
      );

  Widget addressAutocompleteInput({
    Key? key,
    String? hint,
    String? label,
    String? errorText,
    String? initialValue,
    TextEditingController? controller,
    required ValueChanged<String> onAddressSelected,
    required Future<PlaceDetails?> Function(String) getPlaceDetails,
    ValueChanged<PlaceDetails>? onPlaceDetailsSelected,
    required Future<List<AddressLocationModel>> Function(String)
        searchAddressWeb,
    bool isRequired = false,
    InputType type = InputType.dark,
  }) =>
      AddressAutocompleteInput(
        key: key,
        hint: hint,
        type: type,
        label: label,
        errorText: errorText,
        controller: controller,
        isRequired: isRequired,
        initialValue: initialValue,
        getPlaceDetails: getPlaceDetails,
        searchAddressWeb: searchAddressWeb,
        onAddressSelected: onAddressSelected,
        onPlaceDetailsSelected: onPlaceDetailsSelected,
      );

  Widget checkboxInput({
    Key? key,
    required String label,
    required bool value,
    ValueChanged<bool?>? onChanged,
    bool tristate = false,
  }) =>
      UiCheckboxInput(
        key: key,
        label: label,
        value: value,
        onChanged: onChanged,
        tristate: tristate,
      );

  Widget multiSelectDropdown<T>({
    Key? key,
    String? label,
    String? hint,
    required List<T> options,
    required List<T> selectedItems,
    required String Function(T) displayText,
    InlineSpan? Function(T)? labelSuffix,
    bool Function(T)? isOptionEnabled,
    required ValueChanged<List<T>> onChanged,
    bool isRequired = false,
    bool isMultiselect = true,
    String? errorText,
    Future<void> Function(String)? onSearch,
    Widget Function(T)? children,
    VoidCallback? onAddElement,
    String? labelButton,
    TextEditingController? searchController,
    bool reverseSelectedOrder = false,
    FocusNode? focusNode,
  }) =>
      UiMultiSelectDropdown<T>(
        key: key,
        label: label,
        hint: hint,
        options: options,
        selectedItems: selectedItems,
        displayText: displayText,
        labelSuffix: labelSuffix,
        isOptionEnabled: isOptionEnabled,
        onChanged: onChanged,
        isRequired: isRequired,
        children: children,
        isMultiselect: isMultiselect,
        errorText: errorText,
        onSearch: onSearch,
        onAddElement: onAddElement,
        labelButton: labelButton,
        searchController: searchController,
        reverseSelectedOrder: reverseSelectedOrder,
        focusNode: focusNode,
      );

  Widget specializationSelector({
    Key? key,
    String? selectedSpecialization,
    required ValueChanged<String?> onChanged,
    required List<MedicalSpecialization> initialList,
    String? errorText,
    bool isRequired = false,
    InputType type = InputType.dark,
  }) =>
      SpecializationSelector(
        key: key,
        selectedSpecialization: selectedSpecialization,
        onChanged: onChanged,
        initialList: initialList,
        errorText: errorText,
        isRequired: isRequired,
        type: type,
      );
}

class UiLogo {
  Widget iatrosLogo({
    Key? key,
    double? width,
    double? height,
    bool showText = true,
    Color? textColor,
    double? textSize,
  }) =>
      UiIatrosLogo(
        key: key,
        width: width,
        height: height,
        showText: showText,
        textColor: textColor,
        textSize: textSize,
      );

  Widget iatrosLogoVertical({
    Key? key,
    double? width,
    double? height,
  }) =>
      UiIatrosLogoVertical(
        key: key,
        width: width,
        height: height,
      );

  Widget iatrosLogoIcon({
    Key? key,
    double? size,
    Color? color,
  }) =>
      UiIatrosLogoIcon(
        key: key,
        size: size,
        color: color,
      );
}

enum _FeedbackPopUpType { success, error, info }

class _ConfirmationPopUpContent extends StatelessWidget {
  const _ConfirmationPopUpContent({
    required this.title,
    this.description,
    required this.onConfirm,
    required this.onCancel,
    this.confirmLabel = 'Aceptar',
    this.cancelLabel = 'Cancelar',
    this.size = AlertSize.medium,
  });

  final String title;
  final String? description;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;
  final String confirmLabel;
  final String cancelLabel;
  final AlertSize size;

  double get _iconSize {
    switch (size) {
      case AlertSize.short:
        return 40;
      case AlertSize.medium:
        return 56;
      case AlertSize.large:
        return 72;
      case AlertSize.xlarge:
        return 80;
    }
  }

  double get _maxWidthFactor {
    switch (size) {
      case AlertSize.short:
        return 0.65;
      case AlertSize.medium:
        return 0.85;
      case AlertSize.large:
        return 0.92;
      case AlertSize.xlarge:
        return 0.98;
    }
  }

  EdgeInsets get _padding {
    switch (size) {
      case AlertSize.short:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingMD,
          vertical: AppSpacing.paddingMD,
        );
      case AlertSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL,
          vertical: AppSpacing.paddingLG,
        );
      case AlertSize.large:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL * 1.25,
          vertical: AppSpacing.paddingXL,
        );
      case AlertSize.xlarge:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL * 1.5,
          vertical: AppSpacing.paddingXL * 1.25,
        );
    }
  }

  double get _spacingAfterIcon {
    switch (size) {
      case AlertSize.short:
        return AppSpacing.sm;
      case AlertSize.medium:
        return AppSpacing.lg;
      case AlertSize.large:
        return AppSpacing.xl;
      case AlertSize.xlarge:
        return AppSpacing.xl;
    }
  }

  TextStyle get _titleStyle {
    switch (size) {
      case AlertSize.short:
        return AppTypography.bodyLarge.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        );
      case AlertSize.medium:
        return AppTypography.h4.copyWith(color: AppColors.textPrimary);
      case AlertSize.large:
        return AppTypography.h3.copyWith(color: AppColors.textPrimary);
      case AlertSize.xlarge:
        return AppTypography.h2.copyWith(color: AppColors.textPrimary);
    }
  }

  TextStyle get _descriptionStyle {
    switch (size) {
      case AlertSize.short:
        return AppTypography.bodySmall.copyWith(
          color: AppColors.textSecondary,
        );
      case AlertSize.medium:
        return AppTypography.bodyMedium.copyWith(
          color: AppColors.textSecondary,
        );
      case AlertSize.large:
        return AppTypography.bodyLarge.copyWith(
          color: AppColors.textSecondary,
        );
      case AlertSize.xlarge:
        return AppTypography.bodyLarge.copyWith(
          color: AppColors.textSecondary,
        );
    }
  }

  double get _radius {
    switch (size) {
      case AlertSize.short:
        return AppSpacing.radiusSM;
      case AlertSize.medium:
        return AppSpacing.radiusMD;
      case AlertSize.large:
        return AppSpacing.radiusLG;
      case AlertSize.xlarge:
        return AppSpacing.radiusLG;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: context.sizeWidth(_maxWidthFactor),
      ),
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.help_outline,
            size: _iconSize,
            color: AppColors.primary,
          ),
          SizedBox(height: _spacingAfterIcon),
          Text(
            title,
            style: _titleStyle,
            textAlign: TextAlign.center,
          ),
          if (description != null && description!.isNotEmpty) ...[
            SizedBox(
                height:
                    size == AlertSize.short ? AppSpacing.xs : AppSpacing.sm),
            Text(
              description!,
              style: _descriptionStyle,
              textAlign: TextAlign.center,
            ),
          ],
          SizedBox(
              height: size == AlertSize.short ? AppSpacing.md : AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: UiSecondaryButton(
                  label: cancelLabel,
                  onPressed: onCancel,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: UiPrimaryButton(
                  label: confirmLabel,
                  onPressed: onConfirm,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tamaño visual del pop-up de alerta: [short], [medium], [large].
enum AlertSize {
  short,
  medium,
  large,
  xlarge,
}

class _FeedbackPopUpContent extends StatelessWidget {
  const _FeedbackPopUpContent({
    required this.type,
    required this.title,
    this.description,
    required this.onOk,
    this.okLabel = 'OK',
    this.size = AlertSize.medium,
  });

  final _FeedbackPopUpType type;
  final String title;
  final String? description;
  final VoidCallback onOk;
  final String okLabel;
  final AlertSize size;

  Color get _iconColor {
    switch (type) {
      case _FeedbackPopUpType.success:
        return AppColors.success;
      case _FeedbackPopUpType.error:
        return AppColors.error;
      case _FeedbackPopUpType.info:
        return AppColors.info;
    }
  }

  IconData get _icon {
    switch (type) {
      case _FeedbackPopUpType.success:
        return Icons.check_circle_outline;
      case _FeedbackPopUpType.error:
        return Icons.error_outline;
      case _FeedbackPopUpType.info:
        return Icons.info_outline;
    }
  }

  double get _iconSize {
    switch (size) {
      case AlertSize.short:
        return 40;
      case AlertSize.medium:
        return 56;
      case AlertSize.large:
        return 72;
      case AlertSize.xlarge:
        return 80;
    }
  }

  double get _maxWidthFactor {
    switch (size) {
      case AlertSize.short:
        return 0.65;
      case AlertSize.medium:
        return 0.85;
      case AlertSize.large:
        return 0.92;
      case AlertSize.xlarge:
        return 0.98;
    }
  }

  EdgeInsets get _padding {
    switch (size) {
      case AlertSize.short:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingMD,
          vertical: AppSpacing.paddingMD,
        );
      case AlertSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL,
          vertical: AppSpacing.paddingLG,
        );
      case AlertSize.large:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL * 1.25,
          vertical: AppSpacing.paddingXL,
        );
      case AlertSize.xlarge:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.paddingXL * 1.5,
          vertical: AppSpacing.paddingXL * 1.25,
        );
    }
  }

  double get _spacingAfterIcon {
    switch (size) {
      case AlertSize.short:
        return AppSpacing.sm;
      case AlertSize.medium:
        return AppSpacing.lg;
      case AlertSize.large:
        return AppSpacing.xl;
      case AlertSize.xlarge:
        return AppSpacing.xl;
    }
  }

  TextStyle get _titleStyle {
    switch (size) {
      case AlertSize.short:
        return AppTypography.bodyLarge.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        );
      case AlertSize.medium:
        return AppTypography.h4.copyWith(color: AppColors.textPrimary);
      case AlertSize.large:
        return AppTypography.h3.copyWith(color: AppColors.textPrimary);
      case AlertSize.xlarge:
        return AppTypography.h2.copyWith(color: AppColors.textPrimary);
    }
  }

  TextStyle get _descriptionStyle {
    switch (size) {
      case AlertSize.short:
        return AppTypography.bodySmall.copyWith(
          color: AppColors.textSecondary,
        );
      case AlertSize.medium:
        return AppTypography.bodyMedium.copyWith(
          color: AppColors.textSecondary,
        );
      case AlertSize.large:
        return AppTypography.bodyLarge.copyWith(
          color: AppColors.textSecondary,
        );
      case AlertSize.xlarge:
        return AppTypography.bodyLarge.copyWith(
          color: AppColors.textSecondary,
        );
    }
  }

  double get _radius {
    switch (size) {
      case AlertSize.short:
        return AppSpacing.radiusSM;
      case AlertSize.medium:
        return AppSpacing.radiusMD;
      case AlertSize.large:
        return AppSpacing.radiusLG;
      case AlertSize.xlarge:
        return AppSpacing.radiusLG;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: context.sizeWidth(_maxWidthFactor),
      ),
      padding: _padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _icon,
            size: _iconSize,
            color: _iconColor,
          ),
          SizedBox(height: _spacingAfterIcon),
          Text(
            title,
            style: _titleStyle,
            textAlign: TextAlign.center,
          ),
          if (description != null && description!.isNotEmpty) ...[
            SizedBox(
                height:
                    size == AlertSize.short ? AppSpacing.xs : AppSpacing.sm),
            Text(
              description!,
              style: _descriptionStyle,
              textAlign: TextAlign.center,
            ),
          ],
          SizedBox(
              height: size == AlertSize.short ? AppSpacing.md : AppSpacing.xl),
          UiPrimaryButton(
            label: okLabel,
            width: double.infinity,
            onPressed: onOk,
          ),
        ],
      ),
    );
  }
}

class UiPopUp {
  Widget loadingOverlay({
    Key? key,
    required bool isLoading,
    required Widget child,
  }) =>
      LoadingOverlay(
        key: key,
        isLoading: isLoading,
        child: child,
      );

  /// Muestra un pop-up de éxito (icono verde, título y descripción opcional).
  /// [size]: [AlertSize.short], [AlertSize.medium] o [AlertSize.large].
  /// Al tocar el fondo transparente se cierra el pop-up.
  Future<void> showSuccess(
    BuildContext context, {
    required String title,
    String? description,
    AlertSize size = AlertSize.medium,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: _FeedbackPopUpContent(
            type: _FeedbackPopUpType.success,
            title: title,
            description: description,
            onOk: () => Navigator.of(context).pop(),
            size: size,
          ),
        );
      },
    );
  }

  /// Muestra un pop-up de error (icono rojo, título y descripción opcional).
  /// [size]: [AlertSize.short], [AlertSize.medium] o [AlertSize.large].
  /// Al tocar el fondo transparente se cierra el pop-up.
  Future<void> showError(
    BuildContext context, {
    required String title,
    String? description,
    AlertSize size = AlertSize.medium,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: _FeedbackPopUpContent(
            type: _FeedbackPopUpType.error,
            title: title,
            description: description,
            onOk: () => Navigator.of(context).pop(),
            size: size,
          ),
        );
      },
    );
  }

  /// Muestra un pop-up de información (icono azul, título y descripción opcional).
  /// [size]: [AlertSize.short], [AlertSize.medium] o [AlertSize.large].
  /// Al tocar el fondo transparente se cierra el pop-up.
  Future<void> showInfo(
    BuildContext context, {
    required String title,
    String? description,
    String okLabel = 'OK',
    VoidCallback? onOkPressed,
    AlertSize size = AlertSize.medium,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: _FeedbackPopUpContent(
            type: _FeedbackPopUpType.info,
            title: title,
            description: description,
            onOk: () {
              Navigator.of(context).pop();
              onOkPressed?.call();
            },
            okLabel: okLabel,
            size: size,
          ),
        );
      },
    );
  }

  /// Muestra un pop-up para escribir un texto largo (ej. una descripción).
  /// Devuelve el texto escrito (recortado) o `null` si se cancela o se
  /// cierra tocando el fondo. Con [isRequired] no deja aceptar vacío.
  /// [extraActionLabel]/[onExtraAction] agregan un botón que ejecuta una
  /// acción sin cerrar el pop-up (ej. ver el PDF actual).
  Future<String?> showTextInput(
    BuildContext context, {
    required String title,
    String? description,
    String? hint,
    String? initialValue,
    String confirmLabel = 'Aceptar',
    String cancelLabel = 'Cancelar',
    bool isRequired = true,
    int minLines = 6,
    int maxLines = 12,
    String? extraActionLabel,
    IconData? extraActionIcon,
    VoidCallback? onExtraAction,
  }) {
    return showDialog<String>(
      context: context,
      barrierDismissible: true,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: UiTextInputPopUpContent(
            title: title,
            description: description,
            hint: hint,
            initialValue: initialValue,
            confirmLabel: confirmLabel,
            cancelLabel: cancelLabel,
            isRequired: isRequired,
            minLines: minLines,
            maxLines: maxLines,
            extraActionLabel: extraActionLabel,
            extraActionIcon: extraActionIcon,
            onExtraAction: onExtraAction,
          ),
        );
      },
    );
  }

  /// Muestra un pop-up de confirmación con botones Cancelar y Aceptar.
  /// [onConfirm] se invoca cuando el usuario toca Aceptar.
  /// El pop-up se cierra automáticamente antes de llamar a [onConfirm].
  Future<void> showConfirmation(
    BuildContext context, {
    required String title,
    String? description,
    required VoidCallback onConfirm,
    String confirmLabel = 'Aceptar',
    String cancelLabel = 'Cancelar',
    AlertSize size = AlertSize.medium,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: _ConfirmationPopUpContent(
            title: title,
            description: description,
            onConfirm: onConfirm,
            onCancel: () => Navigator.of(context).pop(),
            confirmLabel: confirmLabel,
            cancelLabel: cancelLabel,
            size: size,
          ),
        );
      },
    );
  }
}

/// Agrupa todos los widgets del paquete.
class UiWidget {
  UiWidget._();
  static final UiWidget _instance = UiWidget._();
  factory UiWidget() => _instance;

  UiBackgrounds backgrounds = UiBackgrounds();
  UiButtons buttons = UiButtons();
  UiCards cards = UiCards();
  UiInputs inputs = UiInputs();
  UiLogo logo = UiLogo();
  UiPopUp popUp = UiPopUp();
}
