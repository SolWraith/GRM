class CurrencyData {
  int pp;
  int gp;
  int sp;
  int cp;

  CurrencyData({
    this.pp = 0,
    this.gp = 0,
    this.sp = 0,
    this.cp = 0,
  });

  double weightForCoins(
    int amount,
  ) {
    return amount * 0.01;
  }

  double get totalWeight {
    return weightForCoins(pp) +
        weightForCoins(gp) +
        weightForCoins(sp) +
        weightForCoins(cp);
  }

  double get totalGpValue {
    return (pp * 10) +
        gp +
        (sp * 0.1) +
        (cp * 0.01);
  }

  double get ppWeight =>
      weightForCoins(pp);

  double get gpWeight =>
      weightForCoins(gp);

  double get spWeight =>
      weightForCoins(sp);

  double get cpWeight =>
      weightForCoins(cp);
}