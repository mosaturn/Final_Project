import 'package:flutter/material.dart';
import 'language_notifier.dart';

WidgetBuilder localeAware(Widget Function(BuildContext) builder) {
  return (context) => ValueListenableBuilder<bool>(
        valueListenable: isArabicNotifier,
        builder: (context, _, __) => builder(context),
      );
}
