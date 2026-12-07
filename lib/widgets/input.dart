import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:fl_clash/models/common.dart';
import 'package:fl_clash/providers/providers.dart';
import 'package:fl_clash/widgets/dialog.dart';
import 'package:fl_clash/widgets/inherited.dart';
import 'package:fl_clash/widgets/null_status.dart';
import 'package:fl_clash/widgets/pop_scope.dart';
import 'package:fl_clash/widgets/scaffold.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'effect.dart';
import 'list.dart';
import 'theme.dart';
part 'input_pages.dart';

class OptionsDialog<T> extends StatelessWidget {
  final String title;
  final List<T> options;
  final T value;
  final String Function(T value) textBuilder;

  const OptionsDialog({
    super.key,
    required this.title,
    required this.options,
    required this.textBuilder,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return CommonDialog(
      title: title,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: RadioGroup(
        onChanged: (value) {
          Navigator.of(context).pop(value);
        },
        groupValue: value,
        child: Wrap(
          children: [
            for (final option in options)
              Builder(
                builder: (context) {
                  if (value == option) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      Scrollable.ensureVisible(context);
                    });
                  }
                  return ListItem.radio(
                    value: option,
                    onTap: () {
                      Navigator.of(context).pop(option);
                    },
                    title: Text(textBuilder(option)),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class CommonCheckBox extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final bool isCircle;

  const CommonCheckBox({
    required this.value,
    required this.onChanged,
    this.isCircle = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      shape: isCircle ? AppShape.circle : null,
      value: value,
      onChanged: onChanged,
    );
  }
}

class InputDialog extends StatefulWidget {
  final String title;
  final String value;
  final String? suffixText;
  final String? labelText;
  final String? resetValue;
  final String? hintText;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final bool? obscureText;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final bool autofocus;
  final List<Widget> Function(
    TextEditingController controller,
    VoidCallback submit,
  )?
  actionsBuilder;

  const InputDialog({
    super.key,
    required this.title,
    required this.value,
    this.suffixText,
    this.resetValue,
    this.hintText,
    this.validator,
    this.obscureText,
    this.labelText,
    this.maxLength,
    this.inputFormatters,
    this.keyboardType,
    this.autofocus = false,
    this.actionsBuilder,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  @override
  State<InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<InputDialog> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _textController;

  String get value => widget.value;

  String get title => widget.title;

  String? get suffixText => widget.suffixText;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: value);
  }

  Future<void> _handleUpdate() async {
    if (_formKey.currentState?.validate() == false) return;
    final text = _textController.value.text;
    Navigator.of(context).pop<String>(text);
  }

  Future<void> _handleReset() async {
    if (widget.resetValue == null) {
      return;
    }
    Navigator.of(context).pop<String>(widget.resetValue);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return CommonDialog(
      title: title,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      actions:
          widget.actionsBuilder?.call(_textController, _handleUpdate) ??
          [
            if (widget.resetValue != null &&
                _textController.value.text != widget.resetValue)
              TextButton(
                onPressed: _handleReset,
                child: Text(appLocalizations.reset),
              ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(appLocalizations.cancel),
            ),
            TextButton(
              onPressed: _handleUpdate,
              child: Text(appLocalizations.submit),
            ),
          ],
      child: Form(
        autovalidateMode: widget.autovalidateMode,
        key: _formKey,
        child: Wrap(
          runSpacing: 16,
          children: [
            TextFormField(
              autofocus: widget.autofocus,
              maxLength: widget.maxLength,
              inputFormatters: widget.inputFormatters,
              obscureText: widget.obscureText ?? false,
              keyboardType: widget.keyboardType ?? TextInputType.text,
              textInputAction: widget.keyboardType == TextInputType.multiline
                  ? TextInputAction.newline
                  : TextInputAction.done,
              maxLines: widget.obscureText == true ? 1 : 5,
              minLines: 1,
              controller: _textController,
              onFieldSubmitted: (_) {
                _handleUpdate();
              },
              decoration: InputDecoration(
                suffixText: suffixText,
                hintText: widget.hintText,
                labelText: widget.labelText,
              ),
              validator: widget.validator,
            ),
          ],
        ),
      ),
    );
  }
}

class AddDialog extends StatefulWidget {
  final String title;
  final Field? keyField;
  final Field valueField;
  final int? keyMaxLength;
  final int? valueMaxLength;
  final String? valueHelperText;
  final bool autofocus;

  const AddDialog({
    super.key,
    required this.title,
    this.keyField,
    required this.valueField,
    this.keyMaxLength,
    this.valueMaxLength,
    this.valueHelperText,
    this.autofocus = false,
  });

  @override
  State<AddDialog> createState() => _AddDialogState();
}

class _AddDialogState extends State<AddDialog> {
  TextEditingController? _keyController;
  late TextEditingController _valueController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Field? get keyField => widget.keyField;

  Field get valueField => widget.valueField;

  @override
  void initState() {
    super.initState();
    if (keyField != null) {
      _keyController = TextEditingController(text: keyField!.value);
    }
    _valueController = TextEditingController(text: valueField.value);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (keyField != null) {
      Navigator.of(context).pop<MapEntry<String, String>>(
        MapEntry(_keyController!.text, _valueController.text),
      );
    } else {
      Navigator.of(context).pop<String>(_valueController.text);
    }
  }

  @override
  void dispose() {
    _keyController?.dispose();
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return CommonDialog(
      title: widget.title,
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(appLocalizations.cancel),
        ),
        TextButton(onPressed: _submit, child: Text(appLocalizations.confirm)),
      ],
      child: Form(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Wrap(
            runSpacing: 16,
            children: [
              if (keyField != null)
                TextFormField(
                  autofocus: widget.autofocus,
                  maxLines: 3,
                  minLines: 1,
                  inputFormatters: widget.keyMaxLength == null
                      ? null
                      : TextInputLimits.limit(widget.keyMaxLength!),
                  controller: _keyController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(labelText: keyField!.label),
                  validator: (String? value) {
                    String? res;
                    if (keyField!.validator != null) {
                      res = keyField!.validator!(value);
                    }
                    if (res != null) {
                      return res;
                    }
                    if (value == null || value.isEmpty) {
                      return appLocalizations.emptyTip(appLocalizations.key);
                    }
                    return null;
                  },
                ),
              TextFormField(
                autofocus: widget.autofocus && keyField == null,
                maxLines: 3,
                minLines: 1,
                inputFormatters: widget.valueMaxLength == null
                    ? null
                    : TextInputLimits.limit(widget.valueMaxLength!),
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                controller: _valueController,
                decoration: InputDecoration(
                  labelText: valueField.label,
                  helperText: widget.valueHelperText,
                ),
                onFieldSubmitted: (_) {
                  _submit();
                },
                validator: (String? value) {
                  String? res;
                  if (valueField.validator != null) {
                    res = valueField.validator!(value);
                  }
                  if (res != null) {
                    return res;
                  }
                  if (value == null || value.isEmpty) {
                    return appLocalizations.emptyTip(appLocalizations.value);
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MapEntryListDialog extends StatefulWidget {
  final String title;
  final Field keyField;
  final List<String> values;
  final String valueLabel;
  final int? keyMaxLength;
  final int? valueMaxLength;

  const MapEntryListDialog({
    super.key,
    required this.title,
    required this.keyField,
    required this.values,
    required this.valueLabel,
    this.keyMaxLength,
    this.valueMaxLength,
  });

  @override
  State<MapEntryListDialog> createState() => _MapEntryListDialogState();
}

class _MapEntryListDialogState extends State<MapEntryListDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _keyController;
  final _valueControllers = <TextEditingController>[];
  final _valueFocusNodes = <FocusNode>[];

  @override
  void initState() {
    super.initState();
    _keyController = TextEditingController(text: widget.keyField.value);
    final values = widget.values.isEmpty ? const [''] : widget.values;
    for (final value in values) {
      _valueControllers.add(TextEditingController(text: value));
      _valueFocusNodes.add(FocusNode());
    }
  }

  void _addValue() {
    setState(() {
      _valueControllers.add(TextEditingController());
      _valueFocusNodes.add(FocusNode());
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _valueFocusNodes.last.requestFocus();
      }
    });
  }

  void _removeValue(int index) {
    if (_valueControllers.length == 1) {
      _valueControllers.single.clear();
      _valueFocusNodes.single.requestFocus();
      return;
    }
    setState(() {
      _valueControllers.removeAt(index).dispose();
      _valueFocusNodes.removeAt(index).dispose();
    });
  }

  void _handleValueSubmitted(int index) {
    if (index == _valueControllers.length - 1) {
      _addValue();
      return;
    }
    _valueFocusNodes[index + 1].requestFocus();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    Navigator.of(context).pop<MapEntry<String, List<String>>>(
      MapEntry(
        _keyController.text,
        _valueControllers.map((controller) => controller.text).toList(),
      ),
    );
  }

  @override
  void dispose() {
    _keyController.dispose();
    for (final controller in _valueControllers) {
      controller.dispose();
    }
    for (final focusNode in _valueFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    return CommonDialog(
      title: widget.title,
      maxWidth: 360,
      actions: [
        SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              TextButton.icon(
                onPressed: _addValue,
                icon: const Icon(Symbols.add),
                label: Text(appLocalizations.add),
              ),
              const Spacer(),
              TextButton(
                onPressed: Navigator.of(context).pop,
                child: Text(appLocalizations.cancel),
              ),
              TextButton(
                onPressed: _submit,
                child: Text(appLocalizations.confirm),
              ),
            ],
          ),
        ),
      ],
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              autofocus: true,
              controller: _keyController,
              inputFormatters: widget.keyMaxLength == null
                  ? null
                  : TextInputLimits.limit(widget.keyMaxLength!),
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(labelText: widget.keyField.label),
              validator: (value) {
                final error = widget.keyField.validator?.call(value);
                if (error != null) {
                  return error;
                }
                if (value == null || value.isEmpty) {
                  return appLocalizations.emptyTip(appLocalizations.key);
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            for (var index = 0; index < _valueControllers.length; index++) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _valueControllers[index],
                      focusNode: _valueFocusNodes[index],
                      inputFormatters: widget.valueMaxLength == null
                          ? null
                          : TextInputLimits.limit(widget.valueMaxLength!),
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(labelText: widget.valueLabel),
                      validator: (value) => value == null || value.isEmpty
                          ? appLocalizations.emptyTip(widget.valueLabel)
                          : null,
                      onFieldSubmitted: (_) => _handleValueSubmitted(index),
                    ),
                  ),
                  IconButton(
                    tooltip: appLocalizations.delete,
                    onPressed: () => _removeValue(index),
                    icon: const Icon(Symbols.remove_circle_outline),
                  ),
                ],
              ),
              if (index != _valueControllers.length - 1)
                const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class NoInputBorder extends InputBorder {
  const NoInputBorder() : super(borderSide: BorderSide.none);

  @override
  NoInputBorder copyWith({BorderSide? borderSide}) => const NoInputBorder();

  @override
  bool get isOutline => false;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  NoInputBorder scale(double t) => const NoInputBorder();

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRect(rect);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRect(rect);
  }

  @override
  void paintInterior(
    Canvas canvas,
    Rect rect,
    Paint paint, {
    TextDirection? textDirection,
  }) {
    canvas.drawRect(rect, paint);
  }

  @override
  bool get preferPaintInterior => true;

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {}
}
