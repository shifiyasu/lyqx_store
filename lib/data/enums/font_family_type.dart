enum FontFamilyType { inter, urbanist, lora }

extension FontFamilyTypeExtension on FontFamilyType {
  /// Returns the proper string name of the font family.
  String get fontName {
    switch (this) {
      case FontFamilyType.inter:
        return 'Inter';
      case FontFamilyType.urbanist:
        return 'Urbanist';
      case FontFamilyType.lora:
        return 'Lora';
    }
  }
}
