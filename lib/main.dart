import 'package:flutter/material.dart';

void main() => runApp(const ProfilApp());

class ProfilApp extends StatelessWidget {
  const ProfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilForm(),
    );
  }
}

class ProfilForm extends StatefulWidget {
  const ProfilForm({super.key});

  @override
  State<ProfilForm> createState() => _ProfilFormState();
}

class _ProfilFormState extends State<ProfilForm> {
  final TextEditingController _namaController = TextEditingController();

  String? _jenisKelamin;

  bool hobiOlahraga = false;
  bool hobiMusik = false;
  bool hobiMembaca = false;
  bool hobiGame = false;

  bool setuju = false;

  bool get isFormValid =>
      _namaController.text.isNotEmpty && _jenisKelamin != null && setuju;

  void _tampilkanData() {
    String nama = _namaController.text;
    String jk = _jenisKelamin ?? "-";
    String hobi = "";
    if (hobiOlahraga) hobi += "Olahraga, ";
    if (hobiMusik) hobi += "Musik, ";
    if (hobiMembaca) hobi += "Membaca, ";
    if (hobiGame) hobi += "Bermain Game, ";
    if (hobi.isEmpty) hobi = "-";
    else hobi = hobi.substring(0, hobi.length - 2);

    String syarat = setuju ? "Ya" : "Tidak";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Data Profil Anda"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama: $nama"),
            Text("Jenis Kelamin: $jk"),
            Text("Hobi: $hobi"),
            Text("Menyetujui Syarat: $syarat"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Profil Sederhana")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nama
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Nama Lengkap",
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 20),

            const Text("Jenis Kelamin:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text("Laki-laki"),
                    value: "Laki-laki",
                    groupValue: _jenisKelamin,
                    onChanged: (value) {
                      setState(() {
                        _jenisKelamin = value;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text("Perempuan"),
                    value: "Perempuan",
                    groupValue: _jenisKelamin,
                    onChanged: (value) {
                      setState(() {
                        _jenisKelamin = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            const Text("Hobi:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            CheckboxListTile(
              value: hobiOlahraga,
              title: const Text("Olahraga"),
              onChanged: (val) => setState(() => hobiOlahraga = val!),
            ),
            CheckboxListTile(
              value: hobiMusik,
              title: const Text("Musik"),
              onChanged: (val) => setState(() => hobiMusik = val!),
            ),
            CheckboxListTile(
              value: hobiMembaca,
              title: const Text("Membaca"),
              onChanged: (val) => setState(() => hobiMembaca = val!),
            ),
            CheckboxListTile(
              value: hobiGame,
              title: const Text("Bermain Game"),
              onChanged: (val) => setState(() => hobiGame = val!),
            ),
            const SizedBox(height: 10),

            SwitchListTile(
              value: setuju,
              title: const Text("Saya menyetujui Syarat dan Ketentuan"),
              onChanged: (val) => setState(() => setuju = val),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isFormValid ? _tampilkanData : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




























// import 'package:flutter/material.dart';
//
// void main() => runApp(const CombinedApp());
//
// class CombinedApp extends StatelessWidget {
//   const CombinedApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CombinedExample(),
//     );
//   }
// }
//
// class CombinedExample extends StatefulWidget {
//   const CombinedExample({super.key});
//
//   @override
//   State<CombinedExample> createState() => _CombinedExampleState();
// }
//
// class _CombinedExampleState extends State<CombinedExample> {
//   // Checkbox values
//   bool checkboxValue1 = false;
//   bool checkboxValue2 = false;
//   bool checkboxValue3 = false;
//   bool checkboxValue4 = false;
//
//   // Switch value
//   bool agreement = false;
//
//   // TextField controller
//   final TextEditingController _passwordController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Form Profil Sederhana')),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: <Widget>[
//             // TextField Password
//             const Text(
//               "Masukkan Password:",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             TextField(
//               controller: _passwordController,
//               obscureText: true,
//               decoration: const InputDecoration(
//                 border: OutlineInputBorder(),
//                 labelText: 'Password',
//               ),
//             ),
//             const SizedBox(height: 20),
//
//             const Text(
//               "Hobi Anda:",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//
//             CheckboxListTile(
//               value: checkboxValue1,
//               onChanged: (bool? value) {
//                 setState(() {
//                   checkboxValue1 = value!;
//                 });
//               },
//               title: const Text('Olahraga'),
//             ),
//             CheckboxListTile(
//               value: checkboxValue2,
//               onChanged: (bool? value) {
//                 setState(() {
//                   checkboxValue2 = value!;
//                 });
//               },
//               title: const Text('Musik'),
//             ),
//             CheckboxListTile(
//               value: checkboxValue3,
//               onChanged: (bool? value) {
//                 setState(() {
//                   checkboxValue3 = value!;
//                 });
//               },
//               title: const Text('Membaca'),
//             ),
//             CheckboxListTile(
//               value: checkboxValue4,
//               onChanged: (bool? value) {
//                 setState(() {
//                   checkboxValue4 = value!;
//                 });
//               },
//               title: const Text('Bermain Game'),
//             ),
//
//             const SizedBox(height: 20),
//             SwitchListTile(
//               value: agreement,
//               title: const Text('Saya menyetujui Syarat dan Ketentuan'),
//               onChanged: (bool value) {
//                 setState(() {
//                   agreement = value;
//                 });
//               },
//             ),
//
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 String password = _passwordController.text;
//                 String hobbies = "";
//                 if (checkboxValue1) hobbies += "Olahraga, ";
//                 if (checkboxValue2) hobbies += "Musik, ";
//                 if (checkboxValue3) hobbies += "Membaca, ";
//                 if (checkboxValue4) hobbies += "Bermain Game, ";
//
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text(
//                       "Password: $password\n"
//                           "Hobi: ${hobbies.isEmpty ? 'Tidak ada' : hobbies}\n"
//                           "Setuju: ${agreement ? 'Ya' : 'Tidak'}",
//                     ),
//                   ),
//                 );
//               },
//               child: const Text("Submit"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//

























// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }
//
// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.
//
//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;
//
//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ), // This trailing comma makes auto-formatting nicer for build methods.
//     );
//   }
// }
