class CheckRecordTableRow {
  final int recordId;
  final int createTime;

  final bool wallet;
  final bool tapWater;
  final bool power;
  final bool gas;
  final bool idCard;
  final bool keys;

  CheckRecordTableRow({
    required this.recordId,
    required this.createTime,
    required this.wallet,
    required this.tapWater,
    required this.power,
    required this.gas,
    required this.idCard,
    required this.keys,
  });
}
