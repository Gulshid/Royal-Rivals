import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/empire_store.dart';
import '../domain/catalog.dart';
import '../features/hub.dart';
import '../features/auction.dart';
import 'theme.dart';
class RoyalRivals extends StatelessWidget {
 const RoyalRivals({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'Royal Rivals',theme:royalTheme(),home:const Splash());
}
class Splash extends StatefulWidget {const Splash({super.key}); @override State<Splash> createState()=>_SplashState();}
class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
 late final AnimationController animation=AnimationController(vsync:this,duration:const Duration(milliseconds:1400))..forward();
 @override void dispose(){animation.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(body:Stack(fit:StackFit.expand,children:[Image.asset('assets/art/city.png',fit:BoxFit.cover),const ColoredBox(color:Color(0xc900090b)),Center(child:FadeTransition(opacity:animation,child:Column(mainAxisSize:MainAxisSize.min,children:[const Icon(Icons.diamond_outlined,color:gold,size:60),const Text('ROYAL RIVALS',style:TextStyle(fontSize:44,fontWeight:FontWeight.w900,letterSpacing:8,color:gold)),const Text('SHERU  /  SAMPAWA',style:TextStyle(letterSpacing:6)),const SizedBox(height:26),FilledButton(onPressed:()=>Navigator.of(context).pushReplacement(MaterialPageRoute(builder:(_)=>const GameShell())),child:const Text('ENTER THE EMPIRE'))])))]));
}
class GameShell extends ConsumerStatefulWidget {const GameShell({super.key});@override ConsumerState<GameShell> createState()=>_GameShellState();}
class _GameShellState extends ConsumerState<GameShell>{
 int tab=0;
 static const destinations=[('Empire',Icons.dashboard_outlined),('Business',Icons.business_center_outlined),('Auction',Icons.gavel),('Garage',Icons.directions_car_outlined),('Properties',Icons.apartment),('Missions',Icons.flag_outlined),('Profile',Icons.person_outline)];
 @override Widget build(BuildContext context){final e=ref.watch(empireProvider);return Scaffold(body:SafeArea(child:Row(children:[Container(width:104,color:panel,child:Column(children:[const SizedBox(height:8),const Icon(Icons.diamond_outlined,color:gold),const Text('ROYAL',style:TextStyle(color:gold,letterSpacing:3,fontSize:10)),Expanded(child:ListView.builder(itemCount:destinations.length,itemBuilder:(context,i)=>Padding(padding:const EdgeInsets.symmetric(horizontal:6,vertical:2),child:InkWell(borderRadius:BorderRadius.circular(10),onTap:()=>setState(()=>tab=i),child:Container(padding:const EdgeInsets.symmetric(vertical:8),decoration:BoxDecoration(color:tab==i?gold.withValues(alpha:.14):Colors.transparent,borderRadius:BorderRadius.circular(10)),child:Column(children:[Icon(destinations[i].$2,color:tab==i?gold:muted,size:22),Text(destinations[i].$1,style:TextStyle(fontSize:11,color:tab==i?gold:muted))]))))))])),Expanded(child:Column(children:[Padding(padding:const EdgeInsets.symmetric(horizontal:18,vertical:10),child:Row(children:[Expanded(child:Text(destinations[tab].$1.toUpperCase(),style:const TextStyle(fontWeight:FontWeight.w800,letterSpacing:3,color:gold))),Text('DAY ${e.day}  •  LV ${e.level}'),const SizedBox(width:16),const Icon(Icons.account_balance_wallet_outlined,color:emerald,size:19),const SizedBox(width:6),Text(money(e.cash),style:const TextStyle(color:emerald,fontWeight:FontWeight.bold))])),const Divider(height:1),Expanded(child:KeyedSubtree(key:ValueKey(tab),child:switch(tab){0=>Hub(onNavigate:(i)=>setState(()=>tab=i)),1=>const Market(title:'Business portfolio',deals:businesses),2=>const AuctionScreen(),3=>const Garage(),4=>const Market(title:'Private estates',deals:properties),5=>const MissionsScreen(),_=>const ProfileScreen()}))]))])));}
}
