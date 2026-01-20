/// Baby size descriptions by gestational week (approximate).
String babySizeByWeek(int week) {
  if (week < 4) return 'a tiny poppy seed';
  if (week < 8) return 'a raspberry';
  if (week < 12) return 'a plum';
  if (week < 16) return 'an avocado';
  if (week < 20) return 'a banana';
  if (week < 24) return 'a mango';
  if (week < 28) return 'a cantaloupe (about 1.3 lb)';
  if (week < 32) return 'an eggplant (about 2.5 lb)';
  if (week < 36) return 'a squash (about 4 lb)';
  if (week < 40) return 'a papaya (about 6–7 lb)';
  return 'a watermelon (about 7–8 lb)';
}
