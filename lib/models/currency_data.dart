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

  double get totalWeight {
    return (pp + gp + sp + cp) * 0.01;
  }

  double get totalGpValue {
    return (pp * 10) +
        gp +
        (sp * 0.1) +
        (cp * 0.01);
  }
}