import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/catalog.dart';
final preferencesProvider = Provider<SharedPreferences>((ref) => throw StateError('Preferences required'));
final empireProvider = NotifierProvider<EmpireController, Empire>(EmpireController.new);
class Empire {
  const Empire({this.cash=150000,this.hero=0,this.day=1,this.reputation=10,this.owned=const {'starter':1},this.claimed=const [],this.wins=0,this.races=0,this.car='starter',this.outfit=0,this.savedAt=0});
  final int cash,hero,day,reputation,wins,races,outfit,savedAt;
  final Map<String,int> owned;
  final List<String> claimed;
  final String car;
  int get income => 2500+allDeals.fold<int>(0,(sum,a)=>sum+a.income*(owned[a.id]??0));
  int get worth => cash+allDeals.fold<int>(0,(sum,a)=>sum+a.price*(owned[a.id]??0));
  int get level => 1+reputation~/20;
  int progress(String id) => switch(id){'business'=>businesses.where((a)=>owned.containsKey(a.id)).length,'auction'=>wins,'race'=>races,'property'=>properties.where((a)=>owned.containsKey(a.id)).length,'wealth'=>worth,_=>0};
  Empire copy({int? cash,int? hero,int? day,int? reputation,Map<String,int>? owned,List<String>? claimed,int? wins,int? races,String? car,int? outfit,int? savedAt}) => Empire(cash:cash??this.cash,hero:hero??this.hero,day:day??this.day,reputation:reputation??this.reputation,owned:owned??this.owned,claimed:claimed??this.claimed,wins:wins??this.wins,races:races??this.races,car:car??this.car,outfit:outfit??this.outfit,savedAt:savedAt??this.savedAt);
  Map<String,dynamic> toJson()=>{'cash':cash,'hero':hero,'day':day,'reputation':reputation,'owned':owned,'claimed':claimed,'wins':wins,'races':races,'car':car,'outfit':outfit,'savedAt':savedAt};
  factory Empire.fromJson(Map<String,dynamic> j)=>Empire(cash:j['cash'] as int,hero:j['hero'] as int,day:j['day'] as int,reputation:j['reputation'] as int,owned:Map<String,int>.from(j['owned'] as Map),claimed:List<String>.from(j['claimed'] as List),wins:j['wins'] as int,races:j['races'] as int,car:j['car'] as String,outfit:j['outfit'] as int,savedAt:j['savedAt'] as int);
}
class EmpireController extends Notifier<Empire> {
  @override Empire build(){
    final raw=ref.read(preferencesProvider).getString('royal.empire.v1');
    var e=const Empire();
    try {if(raw!=null) e=Empire.fromJson(jsonDecode(raw) as Map<String,dynamic>);} catch (_) {}
    final now=DateTime.now().millisecondsSinceEpoch;
    final hours=e.savedAt==0?0:((now-e.savedAt)~/3600000).clamp(0,8).toInt();
    e=e.copy(cash:e.cash+hours*e.income~/4,savedAt:now);
    ref.read(preferencesProvider).setString('royal.empire.v1',jsonEncode(e.toJson()));
    return e;
  }
  void commit(Empire e){state=e.copy(savedAt:DateTime.now().millisecondsSinceEpoch);ref.read(preferencesProvider).setString('royal.empire.v1',jsonEncode(state.toJson()));}
  void selectHero(int i)=>commit(state.copy(hero:i));
  void selectCar(String id){if(state.owned.containsKey(id))commit(state.copy(car:id));}
  void outfit(int i)=>commit(state.copy(outfit:i));
  void nextDay()=>commit(state.copy(day:state.day+1,cash:state.cash+state.income));
  bool purchase(AssetDeal a){final level=state.owned[a.id]??0; if(level>=3 || (a.income==0&&level>0)||state.cash<a.price*(level+1))return false;commit(state.copy(cash:state.cash-a.price*(level+1),owned:{...state.owned,a.id:level+1},reputation:state.reputation+5));return true;}
  bool winAuction(AssetDeal a,int bid){if(state.cash<bid||state.owned.containsKey(a.id))return false;commit(state.copy(cash:state.cash-bid,owned:{...state.owned,a.id:1},wins:state.wins+1,reputation:state.reputation+12));return true;}
  void raceResult(bool win,int score){commit(state.copy(cash:state.cash+(win?18000:math.min(5000,score*100)),races:state.races+(win?1:0),reputation:state.reputation+(win?8:1)));}
  bool claim(Mission m){if(state.claimed.contains(m.id)||state.progress(m.id)<m.target)return false;commit(state.copy(cash:state.cash+m.reward,claimed:[...state.claimed,m.id],reputation:state.reputation+10));return true;}
  void reset()=>commit(const Empire());
}
