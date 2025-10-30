// Scaffold(
//         body: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             TextField(
//               controller: inputanNama,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(),
//                 hint: Text("Masukan Nama..."),
//               ),
//             ),
//             TextField(
//               controller: inputanPassword,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(),
//                 hint: Text("Masukan Password..."),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   nama = inputanNama.text;
//                   password = int.parse(inputanPassword.text);
//                 });
//               },
//               child: Text("Submit"),
//             ),
//             Text("$nama"),
//             Text("$password"),
//           ],
//         ),
//       ),