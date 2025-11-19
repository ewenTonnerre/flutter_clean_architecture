class RegexHelper {
  static RegExp emailRegex = RegExp('^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}\$');

  static RegExp phoneNumberRegex = RegExp(r'^(0[1-9])([ .-]?\d{2}){4}$');

  // dd/mm/yyyy
  static RegExp dateRegex =
      RegExp(r"^([0-2][0-9]|(3)[0-1])(\/)(((0)[0-9])|((1)[0-2]))(\/)\d{4}$");

  // 8 char mini, 1 maj, 1 min, 1 number, 1 special char
  static RegExp passwordRegex = RegExp(
      r"^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-.<>]).{8,}$");
}
