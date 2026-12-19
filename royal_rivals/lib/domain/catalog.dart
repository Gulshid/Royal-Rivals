class AssetDeal {
  const AssetDeal(this.id,this.name,this.description,this.price,this.income,this.art);
  final String id,name,description,art;
  final int price,income;
}
const businesses = [
  AssetDeal('cafe','Velvet Lounge','An exclusive members club',35000,1800,'city'),
  AssetDeal('hotel','Imperial Hotel','Five-star hospitality',120000,7200,'mansion'),
  AssetDeal('tower','Crown Tower','Premium commercial offices',420000,29000,'city'),
  AssetDeal('air','Royal Aviation','Private charter business',900000,65000,'jet'),
];
const properties = [
  AssetDeal('villa','Palm Villa','Oceanfront private residence',85000,2400,'mansion'),
  AssetDeal('island','Azure Island','An exclusive tropical escape',650000,18000,'island'),
  AssetDeal('jet','Emperor Jet','Your personal aircraft',450000,9000,'jet'),
];
const cars = [
  AssetDeal('starter','Onyx GT','Balanced grand tourer',0,0,'car'),
  AssetDeal('viper','Viper RS','Agile track specialist',75000,0,'car'),
  AssetDeal('royal','Royal Phantom','High performance flagship',240000,0,'car'),
];
const lots = [
  AssetDeal('art','Golden Dynasty','Rare collectible artwork',28000,1300,'auction'),
  AssetDeal('watch','Imperial Chronograph','Limited edition timepiece',55000,3200,'auction'),
  AssetDeal('yacht','Sovereign Yacht','Private luxury vessel',180000,11000,'island'),
];
const allDeals = [...businesses,...properties,...cars,...lots];
class Mission {
  const Mission(this.id,this.title,this.story,this.target,this.reward);
  final String id,title,story;
  final int target,reward;
}
const missions = [
  Mission('business','The first empire','Sheru: Every empire begins with one investment.',1,18000),
  Mission('auction','The golden showdown','Sampawa: Let us see who owns the auction tonight.',1,25000),
  Mission('race','Midnight champion','Sheru: Prove your skill on the royal circuit.',1,22000),
  Mission('property','A palace of your own','Sampawa: A skyline is nothing without your own address.',1,30000),
  Mission('wealth','The millionaire club','Build a net worth worthy of the crown.',1000000,100000),
];
String money(int n) => '\$${n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',')}';
