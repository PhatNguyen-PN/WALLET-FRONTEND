class NfcScanResult {
  final String technology;
  final String aid;
  final String applicationLabel;
  final String maskedPan;
  final String expiry;
  final List<String> apduLog;

  const NfcScanResult({
    required this.technology,
    required this.aid,
    required this.applicationLabel,
    required this.maskedPan,
    required this.expiry,
    required this.apduLog,
  });
}
