import 'package:material_ui/material_ui.dart';
import 'package:mceasy_widget_v2/presentation/molecules/steps/me_steps.dart';

Widget steps(BuildContext c) => const SizedBox(
    width: 320,
    child: MESteps(currentStep: 1, steps: [
      MEStepData(title: Text('Akun'), description: Text('Isi data diri')),
      MEStepData(title: Text('Alamat'), description: Text('Alamat pengiriman')),
      MEStepData(title: Text('Pembayaran')),
    ]));
