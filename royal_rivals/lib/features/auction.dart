import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme.dart';
import '../data/empire_store.dart';
import '../domain/catalog.dart';
import '../widgets/royal_widgets.dart';
class AuctionScreen extends ConsumerStatefulWidget {const AuctionScreen({super.key});@override ConsumerState<AuctionScreen> createState()=>_AuctionScreenState();}
class _AuctionScreenState extends ConsumerState<AuctionScreen>{
 int index=0,price=0,limit=0,round=0;bool active=false;String message='Select a lot to begin a private auction.';final random=Random();
 AssetDeal get lot=>lots[index];
 void start(){setState((){price=lot.price;limit=(lot.price*(1.15+random.nextDouble()*.8)).round();round=0;active=true;message='The rival has opened the bidding.';});}
 void bid(){final e=ref.read(empireProvider);final increment=max(1000,lot.price~/10);final offer=price+increment;if(offer>e.cash){setState(()=>message='Your wallet cannot cover that bid.');return;}setState((){round++;if(offer+increment>limit){final won=ref.read(empireProvider.notifier).winAuction(lot,offer);price=offer;active=false;message=won?'SOLD! ${lot.name} is yours.':'Purchase could not be completed.';}else{price=offer+increment;message='Rival counterbid in round $round. Your move.';}});}
 @override Widget build(BuildContext context){final e=ref.watch(empireProvider);return ListView(padding:const EdgeInsets.all(16),children:[Text('The royal auction',style:Theme.of(context).textTheme.headlineMedium),const SizedBox(height:10),Wrap(spacing:8,children:[for(final (i,a) in lots.indexed) ChoiceChip(label:Text(a.name),selected:i==index,onSelected:active?null:(_)=>setState((){index=i;price=0;message='Ready for the next auction.';}))]),const SizedBox(height:12),Row(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:Art(lot.art,height:190)),const SizedBox(width:14),Expanded(child:Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(lot.name,style:Theme.of(context).textTheme.titleLarge),Text(lot.description),const SizedBox(height:10),Text(money(active?price:lot.price),style:const TextStyle(color:gold,fontSize:30,fontWeight:FontWeight.bold)),Text(message),const SizedBox(height:12),if(e.owned.containsKey(lot.id))const Text('IN YOUR COLLECTION',style:TextStyle(color:emerald))else if(!active)FilledButton(onPressed:e.cash>=lot.price?start:null,child:const Text('ENTER AUCTION'))else Wrap(spacing:8,runSpacing:8,children:[FilledButton(onPressed:bid,child:Text('Bid ${money(price+max(1000,lot.price~/10))}')),OutlinedButton(onPressed:()=>setState((){active=false;message='You withdrew. The rival wins this round.';}),child:const Text('Withdraw'))])]))))])]);}
}
