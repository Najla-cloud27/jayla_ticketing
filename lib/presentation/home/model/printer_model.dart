class PrinterModel {
  final String name;
  final int address;

  PrinterModel({
    required this.name,
    required this.address,
  });
}

final printerWoe = [
  PrinterModel(name: 'Printer Wii', address: 0x0001),
  PrinterModel(name: 'Printer Wuu', address: 0x0002),
  PrinterModel(name: 'Printer Wooo', address: 0x0003),
];
