import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/slider_indicator/me_slider_indicator.dart';

Widget sliderIndicator(BuildContext c) => const _SliderIndicatorDemo();

class _SliderIndicatorDemo extends StatefulWidget {
  const _SliderIndicatorDemo();
  @override
  State<_SliderIndicatorDemo> createState() => _SliderIndicatorDemoState();
}

class _SliderIndicatorDemoState extends State<_SliderIndicatorDemo> {
  int i = 0;
  @override
  Widget build(BuildContext context) =>
      MESliderIndicator(count: 4, currentIndex: i, onTap: (v) => setState(() => i = v));
}
