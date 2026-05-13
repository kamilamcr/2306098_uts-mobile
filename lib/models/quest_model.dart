class QuestModel {
  String title;
  String rank;
  String reward;
  String image;
  String desc;
  bool isTaken;

  QuestModel({
    required this.title,
    required this.rank,
    required this.reward,
    required this.image,
    required this.desc,
    this.isTaken = false,
  });
}