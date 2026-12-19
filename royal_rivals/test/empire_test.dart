import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:royal_rivals/data/empire_store.dart';
import 'package:royal_rivals/domain/catalog.dart';
void main(){
 TestWidgetsFlutterBinding.ensureInitialized();
 late ProviderContainer container;
 late EmpireController controller;
 setUp(() async {SharedPreferences.setMockInitialValues({});final prefs=await SharedPreferences.getInstance();container=ProviderContainer(overrides:[preferencesProvider.overrideWithValue(prefs)]);controller=container.read(empireProvider.notifier);});
 tearDown(()=>container.dispose());
 test('business purchase increases income and day settlement pays exactly once',(){expect(controller.purchase(businesses.first),true);final before=container.read(empireProvider);expect(before.cash,115000);expect(before.income,4300);controller.nextDay();expect(container.read(empireProvider).cash,119300);});
 test('unaffordable purchases do not change cash',(){expect(controller.purchase(properties[1]),false);expect(container.read(empireProvider).cash,150000);});
 test('mission reward cannot be collected twice',(){expect(controller.claim(missions.first),false);controller.purchase(businesses.first);expect(controller.claim(missions.first),true);expect(controller.claim(missions.first),false);});
 test('auction and race rewards update mission progress',(){expect(controller.winAuction(lots.first,35000),true);expect(controller.winAuction(lots.first,35000),false);controller.raceResult(true,20);expect(container.read(empireProvider).wins,1);expect(container.read(empireProvider).races,1);});
 test('save model round trips',(){controller.selectHero(1);final e=container.read(empireProvider);expect(Empire.fromJson(e.toJson()).hero,1);});
}
