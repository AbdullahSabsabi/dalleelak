import 'package:reactive_forms/reactive_forms.dart';

final formIn = FormGroup({
  'email': FormControl<String>(
    validators: [Validators.required, Validators.email],
  ),
  'password': FormControl<String>(validators: [Validators.required]),
  'showPassword': FormControl<bool>(value: false),
});
