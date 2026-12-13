import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_now/features/home/providers/home_providers.dart';
import 'package:rate_now/features/market/presentation/widgets/rate_card.dart';
import 'package:rate_now/l10n/app_strings.dart';

class HomePage extends ConsumerWidget {
 const HomePage({super.key});
 @override Widget build(BuildContext context, WidgetRef ref) {
  final s=context.s; final theme=Theme.of(context); final rates=ref.watch(featuredRatesProvider);
  return Scaffold(appBar:AppBar(title:Text(s.appName),actions:[IconButton(tooltip:'هشدارها',onPressed:()=>context.push('/alerts'),icon:const Icon(Icons.notifications_none))]),
   body:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(16,8,16,24),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    Text(s.homeRatesTitle,style:theme.textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w700)),
    const SizedBox(height:4),Text(s.homeRatesSubtitle,style:theme.textTheme.bodyMedium?.copyWith(color:theme.colorScheme.onSurfaceVariant)),
    const SizedBox(height:12),Card(child:Padding(padding:const EdgeInsets.all(14),child:Row(children:[const Icon(Icons.info_outline),const SizedBox(width:10),Expanded(child:Text('نرخ‌های زنده هنوز به منبع معتبر متصل نشده‌اند. اطلاعات ناموجود به‌جای قیمت ساختگی نمایش داده می‌شود.'))]))),
    const SizedBox(height:12),for(final rate in rates)...[RateCard(rate:rate),const SizedBox(height:12)],
    const SizedBox(height:8),Text('خدمات RATE NOW',style:theme.textTheme.titleLarge),const SizedBox(height:8),
    Wrap(spacing:8,runSpacing:8,children:[_Quick('تبدیل ارز',Icons.currency_exchange,()=>context.go('/converter')),_Quick('قیمت طلا',Icons.workspace_premium,()=>context.go('/gold')),_Quick('ماشین‌حساب',Icons.calculate,()=>context.go('/calculator')),_Quick('هشدار قیمت',Icons.notifications,()=>context.push('/alerts'))]),
    const SizedBox(height:20),OutlinedButton.icon(onPressed:()=>_advertise(context),icon:const Icon(Icons.campaign_outlined),label:const Text('درخواست تبلیغات در RATE NOW')),
   ])));
 }
 void _advertise(BuildContext context){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('برای تبلیغات در واتساپ با شماره +93730334617 تماس بگیرید.')));}
}
class _Quick extends StatelessWidget{const _Quick(this.title,this.icon,this.onTap);final String title;final IconData icon;final VoidCallback onTap;@override Widget build(BuildContext context)=>ActionChip(avatar:Icon(icon),label:Text(title),onPressed:onTap);}
