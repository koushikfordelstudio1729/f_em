class ChangePasswordSettingsEntity 
{
 final int? pwdMinCharacters;
 final int? pwdMaxCharacters;
 final bool? isPwdUppercase;
 final bool? isPwdLowercase;
 final bool? isPwdNumbers;
 final bool? isPwdSpecialCharacters;

  ChangePasswordSettingsEntity({required this.pwdMinCharacters, required this.pwdMaxCharacters, required this.isPwdUppercase, required this.isPwdLowercase, required this.isPwdNumbers, required this.isPwdSpecialCharacters});

}
