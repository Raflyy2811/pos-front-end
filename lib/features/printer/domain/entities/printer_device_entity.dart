class PrinterDeviceEntity {
  final String name;
  final bool isDefault;

  const PrinterDeviceEntity({
    required this.name,
    this.isDefault = false,
  });
}
