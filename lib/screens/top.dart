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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  'バラバラに保管しているデータをalways contactで、組織内コミュニケーションを効率化できます。',
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: Text('small contact')),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('人数が増えてきて、営業などの管理が難しくなってきた。'),
            ),
            Center(
              child: Text(
                'small contactでは営業や顧客管理など個別で管理していたものをツールでまとめて、上司に報告と確認ができる。',
              ),
            ),
            Center(child: Text('モバイルで簡単に確認できる。')),
            Center(child: Text('事業者規模ごとのわかりやすい料金プランです。')),
            Center(child: Text('機能')),
            Center(child: Text('顧客管理と営業管理')),
            Center(child: Text('顧客管理')),
            Center(
              child: Text(
                '簡単にクリックで顧客の登録、営業の進捗確認、契約状況をPDFで登録、請求管理、連絡内容の保存することができます。',
              ),
            ),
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
            Center(child: const ExpansionTile(title: Text('よくある質問'))),
            Padding(
              padding: EdgeInsets.all(16),
              child: Text('無料体験はありますか。はい。ございます。'),
            ),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              children: [
                TextButton(
                  onPressed: () => context.go('/inquiry'),
                  child: const Text('お問い合わせ'),
                ),
                TextButton(
                  onPressed: () => context.go('/terms'),
                  child: const Text('利用規約'),
                ),
                TextButton(
                  onPressed: () => context.go('/privacy'),
                  child: const Text('プライバシーポリシー'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('©2026 小高憲之介商事'),
          ],
        ),
      ),
    );
  }
}
