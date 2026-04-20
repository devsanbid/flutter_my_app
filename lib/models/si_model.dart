
class SiModel {
  final int princial;
  final int time; 
  final int rate;

  SiModel({required this.princial, required this.time, required this.rate});


  double interest() => (princial * time * rate) / 100;
}
