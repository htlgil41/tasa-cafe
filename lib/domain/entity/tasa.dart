class TasaDomain {
  final String fiat;
  final String asset;
  final String type;
  final int page;
  final int rows;
  final Stats stats;
  final List<Ad> ads;

  TasaDomain({
    required this.fiat,
    required this.asset,
    required this.type,
    required this.page,
    required this.rows,
    required this.stats,
    required this.ads,
  });

  factory TasaDomain.fromJson(Map<String, dynamic> json) => TasaDomain(
    fiat: json["fiat"],
    asset: json["asset"],
    type: json["type"],
    page: json["page"],
    rows: json["rows"],
    stats: Stats.fromJson(json["stats"]),
    ads: List<Ad>.from(json["ads"].map((x) => Ad.fromJson(x))),
  );
}

class Ad {
  final dynamic privilegeDesc;
  final Adv adv;
  final Advertiser advertiser;

  Ad({
    required this.privilegeDesc,
    required this.adv,
    required this.advertiser,
  });

  factory Ad.fromJson(Map<String, dynamic> json) => Ad(
    privilegeDesc: json["privilegeDesc"],
    adv: Adv.fromJson(json["adv"]),
    advertiser: Advertiser.fromJson(json["advertiser"]),
  );
}

class Adv {
  final String price;
  final String tradableQuantity;
  final String minSingleTransAmount;
  final String maxSingleTransAmount;
  final List<TradeMethod> tradeMethods;

  Adv({
    required this.price,
    required this.tradableQuantity,
    required this.minSingleTransAmount,
    required this.maxSingleTransAmount,
    required this.tradeMethods,
  });

  factory Adv.fromJson(Map<String, dynamic> json) => Adv(
    price: json["price"],
    tradableQuantity: json["tradableQuantity"],
    minSingleTransAmount: json["minSingleTransAmount"],
    maxSingleTransAmount: json["maxSingleTransAmount"],
    tradeMethods: List<TradeMethod>.from(
      json["tradeMethods"].map((x) => TradeMethod.fromJson(x)),
    ),
  );
}

class TradeMethod {
  final String payType;
  final String tradeMethodName;
  final String identifier;

  TradeMethod({
    required this.payType,
    required this.tradeMethodName,
    required this.identifier,
  });

  factory TradeMethod.fromJson(Map<String, dynamic> json) => TradeMethod(
    payType: json["payType"],
    tradeMethodName: json["tradeMethodName"],
    identifier: json["identifier"],
  );
}

class Advertiser {
  final String nickName;
  final double monthFinishRate;
  final double positiveRate;
  final int monthOrderCount;

  Advertiser({
    required this.nickName,
    required this.monthFinishRate,
    required this.positiveRate,
    required this.monthOrderCount,
  });

  factory Advertiser.fromJson(Map<String, dynamic> json) => Advertiser(
    nickName: json["nickName"],
    monthFinishRate: json["monthFinishRate"].toDouble(),
    positiveRate: json["positiveRate"].toDouble(),
    monthOrderCount: json["monthOrderCount"],
  );
}

class Stats {
  final int count;
  final double min;
  final double max;
  final double avg;
  final double median;

  Stats({
    required this.count,
    required this.min,
    required this.max,
    required this.avg,
    required this.median,
  });

  factory Stats.fromJson(Map<String, dynamic> json) => Stats(
    count: json["count"],
    min: json["min"].toDouble(),
    max: json["max"].toDouble(),
    avg: json["avg"].toDouble(),
    median: json["median"].toDouble(),
  );
}
