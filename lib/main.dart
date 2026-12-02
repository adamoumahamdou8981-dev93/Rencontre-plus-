import 'package:flutter/material.dart';

const gold = Color(0xFFD5AE57);
const black = Color(0xFF101010);
const panel = Color(0xFF1C1C1C);
const muted = Color(0xFFAAAAAA);

void main() => runApp(const RencontrePlusApp());

class RencontrePlusApp extends StatelessWidget {
  const RencontrePlusApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'RENCONTRE PLUS',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: black,
      colorScheme: const ColorScheme.dark(primary: gold, secondary: gold, surface: panel),
      appBarTheme: const AppBarTheme(backgroundColor: black, foregroundColor: gold, elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: panel,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: gold)),
        labelStyle: const TextStyle(color: Colors.white70),
      ),
    ),
    home: const WelcomeScreen(),
  );
}

class GoldButton extends StatelessWidget {
  final String text; final VoidCallback onTap;
  const GoldButton({super.key, required this.text, required this.onTap});
  @override Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 52,
    child: ElevatedButton(onPressed: onTap, style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold))));
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: Padding(
    padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Spacer(),
      Container(width: 112, height: 112, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: gold, width: 2)), child: const Icon(Icons.favorite, color: gold, size: 58)),
      const SizedBox(height: 24), const Text('RENCONTRE PLUS', style: TextStyle(color: gold, fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
      const SizedBox(height: 10), const Text('Chaque rencontre ouvre une nouvelle histoire.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 28), const Text('AMITIÉ  •  AMOUR  •  MARIAGE', style: TextStyle(color: gold, fontSize: 12, letterSpacing: 1)),
      const Spacer(),
      GoldButton(text: 'Créer mon compte', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()))),
      const SizedBox(height: 12), OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())), style: OutlinedButton.styleFrom(foregroundColor: gold, side: const BorderSide(color: gold), minimumSize: const Size.fromHeight(52)), child: const Text('J’ai déjà un compte')),
      const SizedBox(height: 20), const Text('Réservé aux personnes de 18 ans et plus', style: TextStyle(color: Colors.white38, fontSize: 11)),
    ]))));
}

class RegisterScreen extends StatefulWidget { const RegisterScreen({super.key}); @override State<RegisterScreen> createState() => _RegisterScreenState(); }
class _RegisterScreenState extends State<RegisterScreen> {
  final name = TextEditingController(), email = TextEditingController(), phone = TextEditingController(), password = TextEditingController();
  bool adult = false, accepted = false;
  @override void dispose() { name.dispose(); email.dispose(); phone.dispose(); password.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Créer un compte')), body: ListView(padding: const EdgeInsets.all(22), children: [
    const Text('Bienvenue !', style: TextStyle(color: gold, fontSize: 26, fontWeight: FontWeight.bold)), const SizedBox(height: 8), const Text('Crée ton profil pour faire de nouvelles rencontres.'), const SizedBox(height: 22),
    TextField(controller: name, decoration: const InputDecoration(labelText: 'Prénom ou pseudonyme', prefixIcon: Icon(Icons.person))), const SizedBox(height: 12),
    TextField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Adresse e-mail', prefixIcon: Icon(Icons.email))), const SizedBox(height: 12),
    TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Téléphone avec indicatif pays', prefixIcon: Icon(Icons.phone))), const SizedBox(height: 12),
    TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Mot de passe (8 caractères minimum)', prefixIcon: Icon(Icons.lock))), const SizedBox(height: 18),
    CheckboxListTile(value: adult, activeColor: gold, onChanged: (v) => setState(() => adult = v ?? false), title: const Text('Je confirme avoir 18 ans ou plus'), controlAffinity: ListTileControlAffinity.leading),
    CheckboxListTile(value: accepted, activeColor: gold, onChanged: (v) => setState(() => accepted = v ?? false), title: const Text('J’accepte les conditions et la politique de confidentialité'), controlAffinity: ListTileControlAffinity.leading),
    const SizedBox(height: 12), GoldButton(text: 'Continuer', onTap: () { if (!adult || !accepted || name.text.trim().isEmpty || !email.text.contains('@') || phone.text.trim().isEmpty || password.text.length < 8) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vérifie les champs, ton âge, ton e-mail et ton mot de passe.'))); return; } Navigator.push(context, MaterialPageRoute(builder: (_) => VerificationScreen(email: email.text, phone: phone.text))); }),
    const SizedBox(height: 10), const Text('Prototype : aucun compte ni code SMS/e-mail réel n’est encore créé.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 11)),
  ]));
}

class VerificationScreen extends StatelessWidget { final String email, phone; const VerificationScreen({super.key, required this.email, required this.phone});
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Vérification')), body: Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [const Icon(Icons.verified_user, color: gold, size: 60), const SizedBox(height: 18), const Text('Vérifie tes coordonnées', textAlign: TextAlign.center, style: TextStyle(color: gold, fontSize: 23, fontWeight: FontWeight.bold)), const SizedBox(height: 12), Text('Un code sera envoyé à $phone et à $email.', textAlign: TextAlign.center), const SizedBox(height: 24), const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'Code de vérification')), const SizedBox(height: 18), GoldButton(text: 'Voir la démonstration', onTap: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MemberShell()), (_) => false)), const SizedBox(height: 12), const Text('Démonstration uniquement : les SMS et e-mails réels nécessitent un serveur et un fournisseur connectés.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white38, fontSize: 11))])));
}

class LoginScreen extends StatelessWidget { const LoginScreen({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Connexion')), body: Padding(padding: const EdgeInsets.all(22), child: Column(children: [const TextField(decoration: InputDecoration(labelText: 'E-mail ou téléphone')), const SizedBox(height: 12), const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Mot de passe')), const SizedBox(height: 20), GoldButton(text: 'Ouvrir la démonstration', onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MemberShell()))), const SizedBox(height: 12), const Text('Connexion de démonstration, sans authentification réelle.', style: TextStyle(color: Colors.white38, fontSize: 11))])))); }

class MemberShell extends StatefulWidget { const MemberShell({super.key}); @override State<MemberShell> createState() => _MemberShellState(); }
class _MemberShellState extends State<MemberShell> {
  int index = 0;
  final pages = const [DiscoverScreen(), LikesScreen(), MessagesScreen(), MyProfileScreen()];
  @override Widget build(BuildContext context) => Scaffold(body: SafeArea(child: pages[index]), bottomNavigationBar: NavigationBar(
    backgroundColor: panel, indicatorColor: gold.withOpacity(.18), selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v),
    destinations: const [NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore, color: gold), label: 'Découvrir'), NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite, color: gold), label: 'Favoris'), NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat, color: gold), label: 'Messages'), NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: gold), label: 'Profil')],
  ));
}

class DemoPerson { final String name, age, city, bio; final IconData avatar; final List<String> intents; const DemoPerson(this.name,this.age,this.city,this.bio,this.avatar,this.intents); }
const people = [
  DemoPerson('Aïcha','26 ans','Niamey','J’aime les discussions sincères, la lecture et découvrir de nouvelles choses.',Icons.face_3,['Amitié','Mariage']),
  DemoPerson('Ibrahim','31 ans','Niamey','Calme, respectueux et ouvert aux nouvelles rencontres.',Icons.face,['Amitié','Amour']),
  DemoPerson('Mariam','28 ans','Dosso','Je souhaite construire une relation basée sur la confiance.',Icons.face_4,['Mariage']),
];

class DiscoverScreen extends StatefulWidget { const DiscoverScreen({super.key}); @override State<DiscoverScreen> createState() => _DiscoverScreenState(); }
class _DiscoverScreenState extends State<DiscoverScreen> {
  String filter = 'Tout'; final liked = <String>{};
  @override Widget build(BuildContext context) {
    final visible = people.where((p) => filter == 'Tout' || p.intents.contains(filter)).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(20,16,20,8), child: Row(children: [const Expanded(child: Text('RENCONTRE PLUS', style: TextStyle(color: gold,fontWeight: FontWeight.w900,letterSpacing:1.2,fontSize:19))), IconButton(onPressed: () => _info(context,'Notifications','Tu n’as pas encore de notification.'), icon: const Icon(Icons.notifications_none,color:gold))])),
      const Padding(padding: EdgeInsets.symmetric(horizontal:20), child: Text('Chaque rencontre ouvre une nouvelle histoire.',style:TextStyle(color:muted))),
      SizedBox(height:58, child: ListView(scrollDirection:Axis.horizontal,padding:const EdgeInsets.symmetric(horizontal:14,vertical:10),children:['Tout','Amitié','Amour','Mariage'].map((v)=>Padding(padding:const EdgeInsets.symmetric(horizontal:5),child:ChoiceChip(label:Text(v),selected:filter==v,selectedColor:gold,onSelected:(_)=>setState(()=>filter=v))).toList())),
      Expanded(child: visible.isEmpty ? const Center(child:Text('Aucun profil dans cette catégorie.')) : ListView.builder(padding:const EdgeInsets.fromLTRB(18,4,18,18),itemCount:visible.length,itemBuilder:(context,i){final p=visible[i];return Card(color:panel,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)),clipBehavior:Clip.antiAlias,child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Container(height:170,width:double.infinity,decoration:BoxDecoration(color:const Color(0xFF29251B),borderRadius:BorderRadius.circular(15)),child:Icon(p.avatar,size:100,color:gold)),const SizedBox(height:14),Row(children:[Expanded(child:Text('${p.name}, ${p.age}',style:const TextStyle(fontSize:21,fontWeight:FontWeight.bold))),const Icon(Icons.location_on_outlined,color:gold,size:17),Text(p.city,style:const TextStyle(color:muted))]),const SizedBox(height:8),Text(p.bio,style:const TextStyle(color:Colors.white70)),const SizedBox(height:12),Wrap(spacing:7,children:p.intents.map((v)=>Chip(label:Text(v),backgroundColor:gold.withOpacity(.14),labelStyle:const TextStyle(color:gold,fontSize:12))).toList()),const SizedBox(height:8),Row(children:[Expanded(child:OutlinedButton.icon(onPressed:()=>_info(context,'Profil','Profil de démonstration. Les photos et informations réelles seront chargées après connexion au serveur.'),icon:const Icon(Icons.person_outline),label:const Text('Voir le profil'),style:OutlinedButton.styleFrom(foregroundColor:gold,side:const BorderSide(color:gold)))),const SizedBox(width:10),IconButton.filled(onPressed:()=>setState(()=>liked.add(p.name)),style:IconButton.styleFrom(backgroundColor:gold,foregroundColor:black),icon:Icon(liked.contains(p.name)?Icons.favorite:Icons.favorite_border))])]))); })),
    ]);
  }
}

class LikesScreen extends StatelessWidget { const LikesScreen({super.key}); @override Widget build(BuildContext context)=>const SimplePage(title:'Mes favoris',icon:Icons.favorite_outline,message:'Les profils que tu ajoutes à tes favoris apparaîtront ici.'); }

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Messages', style: TextStyle(color: gold, fontSize: 25, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    const Text('Retrouve ici tes conversations et fais connaissance dans le respect.'),
    const SizedBox(height: 16),
    ...const [
      _ConversationPreview('Aïcha', 'Bonjour ! Comment vas-tu ?', '10:42', Icons.face_3, 2),
      _ConversationPreview('Ibrahim', 'Ravi de faire ta connaissance.', 'Hier', Icons.face, 0),
      _ConversationPreview('Mariam', 'Merci pour ton message.', 'Lun.', Icons.face_4, 0),
    ].map((c) => Card(color: panel, child: ListTile(
      leading: CircleAvatar(backgroundColor: const Color(0xFF393020), child: Icon(c.avatar, color: gold)),
      title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(c.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(c.time, style: const TextStyle(color: muted, fontSize: 11)),
        if (c.unread > 0) CircleAvatar(radius: 9, backgroundColor: gold, child: Text('${c.unread}', style: const TextStyle(color: black, fontSize: 10))),
      ]),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(name: c.name, avatar: c.avatar))),
    ))),
    const SizedBox(height: 12),
    const Text('Exemples de conversations : elles sont fictives et locales à cette démonstration.', style: TextStyle(color: Colors.white38, fontSize: 11)),
  ]);
}

class _ConversationPreview {
  final String name, lastMessage, time; final IconData avatar; final int unread;
  const _ConversationPreview(this.name, this.lastMessage, this.time, this.avatar, this.unread);
}

class _ChatMessage { final String text; final bool mine; _ChatMessage(this.text, this.mine); }

class ChatScreen extends StatefulWidget {
  final String name; final IconData avatar;
  const ChatScreen({super.key, required this.name, required this.avatar});
  @override State<ChatScreen> createState() => _ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen> {
  final input = TextEditingController();
  final messages = <_ChatMessage>[
    _ChatMessage('Bonjour ! Heureux de faire ta connaissance.', false),
    _ChatMessage('Bonjour, moi aussi. Comment vas-tu ?', true),
    _ChatMessage('Très bien merci. Qu’aimes-tu faire pendant ton temps libre ?', false),
  ];
  @override void dispose() { input.dispose(); super.dispose(); }
  void send() {
    final value = input.text.trim();
    if (value.isEmpty) return;
    setState(() { messages.add(_ChatMessage(value, true)); input.clear(); });
  }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Row(children: [
      CircleAvatar(backgroundColor: const Color(0xFF393020), child: Icon(widget.avatar, color: gold)),
      const SizedBox(width: 10), Text(widget.name),
    ]), actions: [IconButton(onPressed: () => _safetyMenu(context, widget.name), icon: const Icon(Icons.more_vert))]),
    body: Column(children: [
      Container(width: double.infinity, color: const Color(0xFF29251B), padding: const EdgeInsets.all(9),
        child: const Text('Respect, consentement et bienveillance : ne partage jamais tes informations sensibles.', textAlign: TextAlign.center, style: TextStyle(color: gold, fontSize: 11))),
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: messages.length, itemBuilder: (context, i) {
        final m = messages[i];
        return Align(alignment: m.mine ? Alignment.centerRight : Alignment.centerLeft, child: Container(
          constraints: const BoxConstraints(maxWidth: 290), margin: const EdgeInsets.symmetric(vertical: 5),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(color: m.mine ? const Color(0xFF5A4824) : panel, borderRadius: BorderRadius.circular(16)),
          child: Text(m.text),
        ));
      })),
      SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(12, 6, 12, 12), child: Row(children: [
        Expanded(child: TextField(controller: input, minLines: 1, maxLines: 4, decoration: const InputDecoration(hintText: 'Écrire un message...', contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 12)))),
        const SizedBox(width: 8),
        IconButton.filled(onPressed: send, style: IconButton.styleFrom(backgroundColor: gold, foregroundColor: black), icon: const Icon(Icons.send)),
      ]))),
    ]),
  );
}

void _safetyMenu(BuildContext context, String person) {
  showModalBottomSheet(context: context, backgroundColor: panel, builder: (sheetContext) => SafeArea(child: Wrap(children: [
    ListTile(leading: const Icon(Icons.block, color: gold), title: const Text('Bloquer ce profil'), onTap: () { Navigator.pop(sheetContext); _confirmSafety(context, 'Bloquer $person', 'Cette personne ne pourra plus te contacter dans la version connectée.'); }),
    ListTile(leading: const Icon(Icons.flag_outlined, color: gold), title: const Text('Signaler ce profil'), onTap: () { Navigator.pop(sheetContext); _confirmSafety(context, 'Signaler $person', 'Le signalement sera transmis à la modération lorsque le serveur sera connecté.'); }),
  ])));
}
void _confirmSafety(BuildContext context, String title, String message) {
  showDialog(context: context, builder: (_) => AlertDialog(backgroundColor: panel, title: Text(title, style: const TextStyle(color: gold)), content: Text(message), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Compris', style: TextStyle(color: gold)))]));
}

class MyProfileScreen extends StatefulWidget { const MyProfileScreen({super.key}); @override State<MyProfileScreen> createState()=>_MyProfileScreenState(); }
class _MyProfileScreenState extends State<MyProfileScreen> {
 final name=TextEditingController(text:'Mon profil'); final city=TextEditingController(text:'Niamey'); final bio=TextEditingController(text:'Présente-toi en quelques mots.'); final selected=<String>{'Amitié'}; final langs=<String>{'Français'};
 @override void dispose(){name.dispose();city.dispose();bio.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(20),children:[const Text('Mon profil',style:TextStyle(color:gold,fontSize:25,fontWeight:FontWeight.bold)),const SizedBox(height:16),Center(child:Container(width:100,height:100,decoration:BoxDecoration(shape:BoxShape.circle,color:panel,border:Border.all(color:gold)),child:const Icon(Icons.person,color:gold,size:55))),const SizedBox(height:20),TextField(controller:name,decoration:const InputDecoration(labelText:'Prénom ou pseudonyme')),const SizedBox(height:12),TextField(controller:city,decoration:const InputDecoration(labelText:'Ville')),const SizedBox(height:12),TextField(controller:bio,maxLines:3,decoration:const InputDecoration(labelText:'Ma présentation')),const SizedBox(height:20),const Text('Mes intentions de rencontre',style:TextStyle(color:gold,fontWeight:FontWeight.bold)),...['Amitié','Amour','Mariage'].map((v)=>CheckboxListTile(value:selected.contains(v),activeColor:gold,contentPadding:EdgeInsets.zero,title:Text(v),onChanged:(yes)=>setState(()=>yes==true?selected.add(v):selected.remove(v)))),const SizedBox(height:10),const Text('Langues parlées',style:TextStyle(color:gold,fontWeight:FontWeight.bold)),...['Français','Haoussa','Zarma'].map((v)=>CheckboxListTile(value:langs.contains(v),activeColor:gold,contentPadding:EdgeInsets.zero,title:Text(v),onChanged:(yes)=>setState(()=>yes==true?langs.add(v):langs.remove(v)))),const SizedBox(height:12),GoldButton(text:'Enregistrer la démonstration',onTap:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Modifications visibles dans cette démonstration uniquement.')))),const SizedBox(height:12),const Text('Les profils ne sont pas encore enregistrés sur un serveur.',textAlign:TextAlign.center,style:TextStyle(color:Colors.white38,fontSize:11))]);
}

class SimplePage extends StatelessWidget { final String title,message; final IconData icon; const SimplePage({super.key,required this.title,required this.icon,required this.message}); @override Widget build(BuildContext context)=>Center(child:Padding(padding:const EdgeInsets.all(28),child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(icon,color:gold,size:58),const SizedBox(height:18),Text(title,style:const TextStyle(color:gold,fontSize:24,fontWeight:FontWeight.bold)),const SizedBox(height:10),Text(message,textAlign:TextAlign.center,style:const TextStyle(color:muted))]))); }
void _info(BuildContext context,String title,String message)=>showDialog(context:context,builder:(_)=>AlertDialog(backgroundColor:panel,title:Text(title,style:const TextStyle(color:gold)),content:Text(message),actions:[TextButton(onPressed:()=>Navigator.pop(context),child:const Text('Fermer',style:TextStyle(color:gold)))]));
