// import 'package:firebase1/SingUp.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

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
//       home: Singup(),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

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

//medicalsore app start
// import 'package:firebase1/signin_page.dart';
// import 'package:firebase1/signup_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'dart:math';
// import 'package:firebase_core/firebase_core.dart';
// ignore: unused_import
import 'package:cloud_firestore/cloud_firestore.dart';

// import 'package:storemedical/SplashScreen.dart';
// ignore: depend_on_referenced_packages

// void main() => runApp(const SimpleMedicineApp());
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   Firebase.initializeApp(); // Initialize Firebase
//   runApp(const SimpleMedicineApp());
// }
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const SimpleMedicineApp());
// }
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // ✅ Add this
  runApp(const SimpleMedicineApp());
  // runapp(const SignInPage());
}

class SimpleMedicineApp extends StatelessWidget {
  const SimpleMedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: Splashscreen(),
      home: MedicineHome(),
    );
  }
}

class MedicineHome extends StatefulWidget {
  const MedicineHome({super.key});

  @override
  _MedicineHomeState createState() => _MedicineHomeState();
}

class _MedicineHomeState extends State<MedicineHome> {
  final TextEditingController _medicineController = TextEditingController();
  final TextEditingController _medicineQuantityController =
      TextEditingController();
  final TextEditingController CustomerName = TextEditingController();

  int finalquantity = 0;

  final List<Map<String, dynamic>> _receiptItems = [];
  double _totalAmount = 0.0;
  int _serialNumber = 1;
  double discount = 0;
  double Payamout = 0;

  // String receiptId=

  // Hardcoded medicine data
  final Map<String, double> _medicineData = {
    "Seawald Tab": 90.10,
    "Naproxin Tablet": 30.33,
    "Bone 10 50mg": 21.12,
    "Paracetamol 500mg": 5.00,
    "Cough Syrup": 45.00,
    "Ibuprofen 400mg": 10.50,
    "Aspirin 75mg": 8.30,
    "Amoxicillin 500mg": 25.00,
    "Azithromycin 250mg": 40.00,
    "Vitamin C Tablets": 15.20,
    "Multivitamin Capsules": 30.50,
    "Calcium Tablets": 28.75,
    "Iron Supplement": 22.10,
    "Antacid Syrup": 18.00,
    "Loratadine 10mg": 12.90,
    "Cetirizine 10mg": 9.80,
    "Metformin 500mg": 35.00,
    "Gliclazide 80mg": 40.00,
    "Losartan 50mg": 38.20,
    "Amlodipine 5mg": 32.50,
    "Atorvastatin 20mg": 48.30,
    "Rosuvastatin 10mg": 55.40,
    "Omeprazole 20mg": 20.00,
    "Esomeprazole 40mg": 28.00,
    "Ranitidine 150mg": 15.00,
    "Famotidine 20mg": 18.00,
    "Pantoprazole 40mg": 26.50,
    "Domperidone 10mg": 12.70,
    "Ondansetron 4mg": 30.20,
    "Dexamethasone 2mg": 14.50,
    "Prednisolone 5mg": 22.30,
    "Hydrocortisone Cream": 19.80,
    "Miconazole Cream": 25.50,
    "Clotrimazole Cream": 21.60,
    "Betamethasone Cream": 24.40,
    "Diclofenac Gel": 29.00,
    "Ibuprofen Gel": 27.50,
    "Lidocaine Gel": 33.00,
    "Salbutamol Inhaler": 80.00,
    "Budesonide Inhaler": 120.00,
    "Fluticasone Inhaler": 110.00,
    "Insulin Injection 10ml": 250.00,
    "Gliclazide MR 30mg": 42.00,
    "Metronidazole 400mg": 18.70,
    "Ciprofloxacin 500mg": 35.40,
    "Levofloxacin 500mg": 50.00,
    "Doxycycline 100mg": 32.20,
    "Clarithromycin 500mg": 45.60,
    "Cefixime 400mg": 55.00,
    "Co-Amoxiclav 625mg": 48.90,
    "Fluconazole 150mg": 20.40,
    "Itraconazole 200mg": 37.50,
    "Ketoconazole Shampoo": 42.80,
    "Mebendazole 100mg": 14.00,
    "Albendazole 400mg": 22.50,
    "Loperamide 2mg": 10.30,
    "ORS Sachet": 5.50,
    "Bismuth Subsalicylate": 12.80,
    "Activated Charcoal Tablets": 18.90,
    "Sodium Bicarbonate": 11.20,
    "Magnesium Hydroxide": 20.00,
    "Calamine Lotion": 15.00,
    "Benzoyl Peroxide Gel": 28.00,
    "Clindamycin Gel": 35.50,
    "Isotretinoin Capsules": 120.00,
    "Minoxidil Solution": 180.00,
    "Finasteride 1mg": 140.00,
    "Dutasteride 0.5mg": 160.00,
    "Tretinoin Cream": 42.00,
    "Adapalene Gel": 38.50,
    "Hydroquinone Cream": 50.00,
    "Sunscreen SPF 50+": 60.00,
    "Antifungal Powder": 22.00,
    "Mupirocin Ointment": 33.50,
    "Silver Sulfadiazine Cream": 40.00,
    "Chlorhexidine Solution": 18.00,
    "Isopropyl Alcohol": 12.50,
    "Hydrogen Peroxide": 10.00,
    "Povidone-Iodine Solution": 14.90,
    "Zinc Oxide Cream": 17.50,
    "Cough Lozenges": 8.90,
    "Throat Spray": 22.00,
    "Nasal Decongestant Spray": 35.00,
    "Eye Lubricant Drops": 28.00,
    "Anti-Allergy Eye Drops": 25.00,
    "Ear Wax Removal Drops": 18.00,
    "Motion Sickness Tablets": 20.50,
    "Melatonin 5mg": 30.00,
    "Magnesium Citrate": 25.50,
    "Folic Acid Tablets": 10.50,
    "Vitamin D3 1000 IU": 22.00,
    "Vitamin B12 Tablets": 18.90,
    "Biotin 5000mcg": 45.00,
    "Collagen Powder": 150.00,
    "Protein Supplement": 200.00,
    "Whey Protein": 250.00,
    "Electrolyte Powder": 35.00,
    "Glucosamine Capsules": 80.00,
    "Omega-3 Fish Oil": 60.00,
    "Probiotic Capsules": 55.00,
    "Lactulose Syrup": 32.00,
    "Senna Laxative Tablets": 15.00,
    "Psyllium Husk": 28.00,
    "Castor Oil": 18.50,
    "Ginger Capsules": 22.50,
  };

  List<String> _suggestions = [];

  void _addMedicineToReceipt() {
    String medicineName = _medicineController.text.trim();
    int quantity = int.tryParse(_medicineQuantityController.text.trim()) ?? 1;

    if (_medicineData.containsKey(medicineName)) {
      double price = _medicineData[medicineName]!;
      double total = price * quantity;

      setState(() {
        _receiptItems.add({
          "S.No": _serialNumber++,
          "name": medicineName,
          "price": price,
          "quantity": quantity,
          "total": total,
        });

        _totalAmount += total;
      });

      _medicineController.clear();
      _medicineQuantityController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Medicine or Quantity!")),
      );
    }
  }

  void _updateSuggestions(String query) {
    setState(() {
      _suggestions =
          _medicineData.keys
              .where(
                (medicine) =>
                    medicine.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
    });
  }

  String generateReceiptId() {
    final now = DateTime.now();
    final random = Random().nextInt(9999); // random number 0–9999
    return "RCPT-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-$random";
  }

  void _resetApp() {
    setState(() {
      _receiptItems.clear();
      _totalAmount = 0.0;
      _serialNumber = 1;
      _medicineController.clear();
      _medicineQuantityController.clear();
      CustomerName.clear();
    });
  }

  void _printReceipt() {
    String receiptId = generateReceiptId(); // ✅ Generate unique ID

    String formattedDate =
        "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";
    String formattedTime = "${DateTime.now().hour}:${DateTime.now().minute}";

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Center(
              child: Column(
                children: [
                  const Text(
                    "Mailk Rizwan PHARMACY B9",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  const Center(
                    child: Text(
                      "Opp DHQ Medical Complex MSK Plaza \n \t\t\t\t\t Hayatabada Phase 1 Kohat\n \t\tPhone-03435926634_03457632145",
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "Receipt ID: $receiptId",
                        style: TextStyle(fontSize: 8),
                      ),

                      SizedBox(width: 5),

                      Text(
                        "Date: $formattedDate Time: $formattedTime",
                        style: const TextStyle(fontSize: 8),
                      ),
                    ],
                  ),
                  Center(
                    child: const Text(
                      "M/S: CASH SALES-WALKING CUSTOM",
                      style: TextStyle(fontSize: 11.5),
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text("Remark: ", style: TextStyle(fontSize: 15)),
                      Text("Ref:", style: TextStyle(fontSize: 15)),
                    ],
                  ),
                  Center(
                    child: Text(
                      "Customer Name : ${CustomerName.text}",
                      style: const TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                  const Divider(thickness: 3.5),
                ],
              ),
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Table(
                  border: TableBorder.all(),
                  children: [
                    TableRow(
                      children:
                          ["S.No", "Item Name", "Qty", "Price", "Total"]
                              .map(
                                (header) => Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: Text(
                                    header,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                    ),
                    ..._receiptItems.map((item) {
                      return TableRow(
                        children:
                            [
                                  Text("${item['S.No']}"),
                                  Text(item['name']),
                                  Text("${item['quantity']}"),
                                  Text("${item['price'].toStringAsFixed(2)}"),
                                  Text("${item['total'].toStringAsFixed(2)}"),
                                ]
                                .map(
                                  (text) => Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: text,
                                  ),
                                )
                                .toList(),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  "Total Amount: $_totalAmount",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 180, 30, 19),
                  ),
                ),

                Text(
                  "Discount: $discount",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 13, 13, 13),
                  ),
                ),

                const SizedBox(height: 10),
                Text(
                  "Pay Amount: $Payamout",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 180, 30, 19),
                  ),
                ),
              ],
            ),
          ),

          // content: Column(
          //   children: [
          //     SizedBox(
          //       height: 100,
          //       child: SingleChildScrollView(
          //         scrollDirection: Axis.vertical,
          //         child: Column(
          //           mainAxisSize: MainAxisSize.min,
          //           children: [
          //             Table(
          //               border: TableBorder.all(),
          //               children: [
          //                 TableRow(
          //                   children:
          //                       ["S.No", "Item Name", "Qty", "Price", "Total"]
          //                           .map(
          //                             (header) => Padding(
          //                               padding: const EdgeInsets.all(5),
          //                               child: Text(
          //                                 header,
          //                                 style: const TextStyle(
          //                                   fontWeight: FontWeight.bold,
          //                                 ),
          //                               ),
          //                             ),
          //                           )
          //                           .toList(),
          //                 ),
          //                 ..._receiptItems.map((item) {
          //                   return TableRow(
          //                     children:
          //                         [
          //                               Text("${item['S.No']}"),
          //                               Text(item['name']),
          //                               Text("${item['quantity']}"),
          //                               Text(
          //                                 "${item['price'].toStringAsFixed(2)}",
          //                               ),
          //                               Text(
          //                                 "${item['total'].toStringAsFixed(2)}",
          //                               ),
          //                             ]
          //                             .map(
          //                               (text) => Padding(
          //                                 padding: const EdgeInsets.all(5),
          //                                 child: text,
          //                               ),
          //                             )
          //                             .toList(),
          //                   );
          //                 }),
          //               ],
          //             ),
          //           ],
          //         ),
          //       ),
          //     ),
          //     const SizedBox(height: 10),
          //     Text(
          //       "Total Amount: $_totalAmount",
          //       style: const TextStyle(
          //         fontSize: 20,
          //         fontWeight: FontWeight.w600,
          //         color: Color.fromARGB(255, 180, 30, 19),
          //       ),
          //     ),

          //     Text(
          //       "Discount: $discount",
          //       style: const TextStyle(
          //         fontSize: 15,
          //         fontWeight: FontWeight.w500,
          //         color: Color.fromARGB(255, 13, 13, 13),
          //       ),
          //     ),

          //     const SizedBox(height: 10),
          //     Text(
          //       "Pay Amount: $Payamout",
          //       style: const TextStyle(
          //         fontSize: 20,
          //         fontWeight: FontWeight.w600,
          //         color: Color.fromARGB(255, 180, 30, 19),
          //       ),
          //     ),
          //   ],
          // ),
          actions: [
            TextButton(
              child: const Text("Close"),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text("Print"),

              // onPressed: () => Navigator.of(context).pop(),
              // onPressed: () async {
              //   String receiptId = generateReceiptId();

              //   await FirebaseFirestore.instance
              //       .collection("receipts")
              //       .doc(receiptId)
              //       .set({
              //         "receiptId": receiptId,
              //         "date": formattedDate,
              //         "time": formattedTime,
              //         "customerName": CustomerName.text,
              //         "items": _receiptItems,
              //         "totalAmount": _totalAmount,
              //         "discount": discount,
              //         "payAmount": Payamout,
              //         "createdAt": FieldValue.serverTimestamp(),
              //       });

              //   Navigator.of(context).pop(); // close dialog
              //   _resetApp(); // clear form after saving
              // },
              onPressed: () async {
                String receiptId = generateReceiptId();

                try {
                  await FirebaseFirestore.instance
                      .collection("receipts")
                      .doc(receiptId)
                      .set({
                        "receiptId": receiptId,
                        "date": formattedDate,
                        "time": formattedTime,
                        "customerName": CustomerName.text,
                        "items": _receiptItems,
                        "totalAmount": _totalAmount,
                        "discount": discount,
                        "payAmount": Payamout,
                        "createdAt": FieldValue.serverTimestamp(),
                      });

                  Navigator.of(context).pop(); // ✅ close dialog
                  _resetApp(); // ✅ clear form after saving

                  // ✅ Success message - Check if widget is mounted
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Receipt saved successfully!"),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                } catch (e) {
                  // ❌ Error message - Check if widget is mounted
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Failed to save receipt: $e"),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  //main 1st screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Rizwan Medical Store",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 16, 134, 79),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            color: Colors.white,
            onPressed: _resetApp,
          ),
        ],
      ),
      body: SingleChildScrollView(
        // Fixes Overflow
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _medicineController,
                decoration: InputDecoration(
                  labelText: "Enter Medicine Name",
                  border: const OutlineInputBorder(),

                  //focus
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 16, 173, 16),
                      width: 2,
                    ),
                  ),
                ),
                onChanged: _updateSuggestions,
              ),
              if (_suggestions.isNotEmpty)
                Container(
                  constraints: const BoxConstraints(maxHeight: 150),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _suggestions.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(_suggestions[index]),
                        onTap: () {
                          _medicineController.text = _suggestions[index];
                          setState(() {
                            _suggestions = [];
                          });
                        },
                      );
                    },
                  ),
                ),
              const SizedBox(height: 10),
              TextField(
                controller: _medicineQuantityController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Quantity",
                  border: const OutlineInputBorder(),

                  //focus
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 16, 173, 16),
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: CustomerName,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Enter Customer Name",
                  border: const OutlineInputBorder(),
                  //focus
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 16, 173, 16),

                      width: 2,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(20),
                child: GestureDetector(
                  onTap: () {
                    _addMedicineToReceipt();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 8, 159, 73),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: MediaQuery.of(context).size.width / 2,
                    height: 40,
                    child: Center(
                      child: Text(
                        "Add Medicine",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              SizedBox(
                height: 290, // Ensures table fits well
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Table(
                    border: TableBorder.all(),
                    children: [
                      TableRow(
                        children:
                            ["S.No", "Item Name", "Qty", "Price", "Total"]
                                .map(
                                  (header) => Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text(
                                      header,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                      ..._receiptItems.map((item) {
                        return TableRow(
                          children:
                              [
                                    Text("${item['S.No']}"),
                                    Text(item['name']),
                                    Text("${item['quantity']}"),
                                    Text("${item['price'].toStringAsFixed(2)}"),
                                    Text("${item['total'].toStringAsFixed(2)}"),
                                  ]
                                  .map(
                                    (widget) => Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: widget,
                                    ),
                                  )
                                  .toList(),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const Divider(height: 4),
              Text(
                "Total: $_totalAmount",
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 7),
              // ElevatedButton(
              //   onPressed: _printReceipt,
              //   child: const Text("Print Receipt"),
              // ),
              Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(20),
                child: GestureDetector(
                  onTap: () {
                    _printReceipt();
                    discount = 5 / 100 * _totalAmount;

                    Payamout = _totalAmount - discount;
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 6, 163, 63),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: MediaQuery.of(context).size.width / 1,
                    height: 40,
                    child: Center(
                      child: Text(
                        "Print Receipt",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//end

// // import 'package:firebase1/Services/Registor.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// // import 'firebase_options.dart';
// //options: DefaultFirebaseOptions.currentPlatform

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       // home: RegisterScreen(),
//       debugShowCheckedModeBanner: false,
//       // home: Scaffold(body: Center(child: Text("Medical App"))),
//     );
//   }
// }
