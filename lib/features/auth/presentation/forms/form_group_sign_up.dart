import 'package:reactive_forms/reactive_forms.dart';

final formUp = FormGroup({
  'firstName': FormControl<String>(validators: [Validators.required]),
  'lastName': FormControl<String>(validators: [Validators.required]),
  'email': FormControl<String>(
    validators: [Validators.required, Validators.email],
  ),
  'password': FormControl<String>(
    validators: [Validators.required, Validators.minLength(6)],
  ),
  'showPassword': FormControl<bool>(value: false),
});
