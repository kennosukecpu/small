// トップページ
// サービス紹介ページ
// 事業用CRM
//　情報をまとめて管理する。
//  会社規模別、オプション別で賢く節約できる。

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class Top extends StatelessWidget {
  const Top({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(child: Text('manage')),

          Center(child: Text('個別で管理していたものをツールで管理で、わかりやすい。')),
          Center(child: Text('携帯で簡単に確認できる。')),
          Center(child: Text('人数ごとのわかりやすい料金プランです。')),
          SizedBox(height: 16),
          Center(
            child: TextButton(
              onPressed: () => context.go('/login'),
              child: Text('ログイン'),
            ),
          ),
          Center(child: Text('使い方')),
          Center(child: Text('料金プランで選び、お支払い後、顧客管理などの機能をご利用頂けます。')),
          Center(child: Text('料金プラン')),
          Center(child: Text('お支払い方法')),
          Center(child: Text('stripeでプランを選び、お支払いください。')),
          Center(child: Text('よくある質問')),
        ],
      ),
    );
  }
}
