import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/core/regex_helper.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FormValidators {
  static const String emptyWarning = 'Ce champ ne peut pas être vide';
  static const String numberWarning = 'Ce champs doit être un nombre';
  static const String postalCodeWarning = 'Code postal incorrect';
  static const String dateWarning = 'Date incorrecte';
  static const String phoneNumberWarning = 'Numéro incorrect';

  static const String emailAlreadyTaken = 'Cette adresse email est déjà prise';
  static const String emailIncorrect = 'Adresse email incorrecte';
  static const String phoneNumberIncorrect = 'Numéro de téléphone incorrecte';

  static const String passwordWrong = 'Mauvais mot de passe';
  static const String passwordShort =
      'Mot de passe trop court (8 car. minimum)';
  static const String passwordWeak =
      'Mot de passe trop faible\nMinimum 1 majuscule, 1 chiffre et un 1 caractère spécial';
  static const String passwordDoesNotMatch =
      'Le mot de passe n\'est pas identique';

  static String? validateNonNullableText(
      {required String? input, required BuildContext context}) {
    if (input == null || input.isEmpty) {
      return AppLocalizations.of(context)!.formFieldEmptyError;
    }
    return null;
  }

  static String? validateEmail(
      {required String? input, required BuildContext context}) {
    if (input == null || input.isEmpty) {
      return AppLocalizations.of(context)!.formFieldEmptyError;
    }

    if (!RegexHelper.emailRegex.hasMatch(input)) {
      return AppLocalizations.of(context)!.emailIncorrectError;
    }
    return null;
  }
}
