# flutter_application_crud

Tugas 2 PPB

## Source Code

```flutter
import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Tugas PPB 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RowColumnPage(),
    );
  }
}

class RowColumnPage extends StatelessWidget{
  const RowColumnPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi PPB Tugas 2', 
        style: TextStyle(color: Colors. black)),
        centerTitle: true
      ),
      body: Center( 
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,

        children: <Widget>[
          Container(
            child: AspectRatio(
              aspectRatio: 1.0, 
              child: Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
                padding: EdgeInsets.all(20.0),
                color: Colors.lightBlue[100],
                child: Center(
                  child: Image.network(
                    'https://picsum.photos/200',
                    fit: BoxFit.cover, 
                    width: 500,
                  )
                )
              )
            )
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
            padding: EdgeInsets.all(20.0), 
            color: Colors.pink[200],
            child: Text('What kind of image is that?', style: TextStyle(fontSize: 16))
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
            padding: EdgeInsets.all(20.0), 
            color: Colors.yellow[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(children: [Icon(Icons.food_bank), Text("Food")]),
                Column(children: [Icon(Icons.landscape), Text("Scenery")]),
                Column(children: [Icon(Icons.people), Text("People")]),
              ]
            )
          ),
          CounterCard()
        ]
      )
      )
    );
     
  }
}

class CounterCard extends StatefulWidget {
  const CounterCard({super.key});

  @override
  _CounterCardState createState() => _CounterCardState();
}

class _CounterCardState extends State<CounterCard> {
  int _counter = 0; 

  void _incrementCounter(){
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
      padding: EdgeInsets.all(20.0),
      width: MediaQuery.of(context).size.width,
      color: Colors.cyan,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Counter here: $_counter", 
          style: TextStyle(fontSize: 16.0)),
          Container(
            color: Colors.cyan [200],
            padding: EdgeInsets.all(5.0),
            child: IconButton(
              onPressed: _incrementCounter,
              icon: Icon(Icons.add, color: Colors.black, size: 16)
            )
          ) 
        ],
      )
    );
  }
}
```

## Penjelasan kode per bagian

```flutter
import 'package:flutter/material.dart';
```
**Penjelasan**: Bagian ini digunakan untuk mengimpor komponen-komponen visual (widgets). 

```flutter
void main(){
  runApp(const MyApp());
}
```
**Penjelasan**: Bagian ini digunakan untuk menginisiasi aplikasi. 

```flutter
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Tugas PPB 2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RowColumnPage(),
    );
  }
}
```
**Penjelasan**: Bagian ini membangun komponen aplikasi dasar, seperti apa judul aplikasi (yang muncul pada keterangan tab jika menggunakan chrome), theme, serta isi page home. Bagian ini dipisah dari main supaya aplikasi bisa melakukan Hot Reload, karena Hot Reload mengambil dari fungsi build dari root suatu class. Super Key digunakan oleh kelas ini untuk menjaga koherensi perubahan dari anak anak tree elemennya. 

Pada bagian theme, digunakan skema warna deepPurple serta UI material dari Google yaitu Material Design 3. Page home diarahkan ke kelas RowColumnPage.


``` flutter
class RowColumnPage extends StatelessWidget{
  const RowColumnPage({Key? key}) : super(key: key);
```

**Penjelasan**: Super Key digunakan oleh kelas ini untuk menjaga koherensi perubahan dari anak anak tree elemennya. 

```flutter
 @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQueryData = MediaQuery.of(context);
    double screenWidth = mediaQueryData.size.width;
    double screenHeight = mediaQueryData.size.height;
```
**Penjelasan**: BuildContext perlu di oper sebagai parameter oleh sistem untuk memberikan konteks kepemilikan kepada widget. Contoh isi konteks ini adalah: mencari lebar dan tinggi berdasarkan konteks laman RowColumnPage. 


```flutter
   return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi PPB Tugas 2', 
        style: TextStyle(color: Colors. black)),
        centerTitle: true
      ),
      body: Center( 
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,

        children: <Widget>[
          Container(
            child: AspectRatio(
              aspectRatio: 1.0, 
              child: Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
                padding: EdgeInsets.all(20.0),
                color: Colors.lightBlue[100],
                child: Center(
                  child: Image.network(
                    'https://picsum.photos/200',
                    fit: BoxFit.cover, 
                    width: 500,
                  )
                )
              )
            )
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
            padding: EdgeInsets.all(20.0), 
            color: Colors.pink[200],
            child: Text('What kind of image is that?', style: TextStyle(fontSize: 16))
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
            padding: EdgeInsets.all(20.0), 
            color: Colors.yellow[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(children: [Icon(Icons.food_bank), Text("Food")]),
                Column(children: [Icon(Icons.landscape), Text("Scenery")]),
                Column(children: [Icon(Icons.people), Text("People")]),
              ]
            )
          ),
          CounterCard()
        ]
      )
      )
    );
     
  }
```

**Penjelasan**: Scaffold adalah widget dasar yang digunakan untuk membangun anak widget-widget dengan template yang tersedia di dalamnya. contoh AppBar dan body. 

1. Pada bagian body, `crossAxisAlignment` dan ` mainAxisAlignment` digunakan untuk mengatur allignment komponen di dalam Column.
2.  Di dalam Column terdapat beberapa komponen Widget yang  akan di bahas setelah ini.

```flutter
 children: <Widget>[
          Container(
            child: AspectRatio(
              aspectRatio: 1.0, 
              child: Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
                padding: EdgeInsets.all(20.0),
                color: Colors.lightBlue[100],
                child: Center(
                  child: Image.network(
                    'https://picsum.photos/200',
                    fit: BoxFit.cover, 
                    width: 500,
                  )
                )
              )
            )
          )
```

**Penjelasan:** Widget ini menggunakan Aspect Ratio di salah satu containernya karena container ini merupakan container untuk gambar. Gambarnya dijadikan sebagai child karena gambar terletak dalam container. EdgeInset digunakan karena padding dan margin properti Container tidak menerima tipe data primitif seperti double atau int. 


```flutter
Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
            padding: EdgeInsets.all(20.0), 
            color: Colors.pink[200],
            child: Text('What kind of image is that?', style: TextStyle(fontSize: 16))
          ),
```
**Penjelasan:** Widget ini menampilkan teks statis dengan latar belakang pink muda. 

```flutter
Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
            padding: EdgeInsets.all(20.0), 
            color: Colors.yellow[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Column(children: [Icon(Icons.food_bank), Text("Food")]),
                Column(children: [Icon(Icons.landscape), Text("Scenery")]),
                Column(children: [Icon(Icons.people), Text("People")]),
              ]
            )
          ),
```
**Penjelasan:** Widget ini menampilkan kolom kolom yang sudah dipisahkan secara adil menggunakan `MainAxisAlignment.spaceEvenly`. Selain itu, `crossAxisAlignment` membantu layout supaya tidak terbuat seacara list vertikal menurun melainkan horizontal. 

```flutter
CounterCard()
        ]
      )
      )
    );
  }
}
```
**Penjelasan:** Pemanggilan custom widget. 



```flutter
class CounterCard extends StatefulWidget {
  const CounterCard({super.key});

  @override
  _CounterCardState createState() => _CounterCardState();
}
```

**Penjelasan:** Custom widget terbuat. CounterCard merupakan widget stateful. Pada class ini, juga dipanggil fungsi untuk kreasi objek state yang akan digunakan untuk menyimpan perubahan state. State counter card didefinisikan di bawahnya. 

```flutter
class _CounterCardState extends State<CounterCard> {
  int _counter = 0; 

  void _incrementCounter(){
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 5.0),
      padding: EdgeInsets.all(20.0),
      width: MediaQuery.of(context).size.width,
      color: Colors.cyan,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Counter here: $_counter", 
          style: TextStyle(fontSize: 16.0)),
          Container(
            color: Colors.cyan [200],
            padding: EdgeInsets.all(5.0),
            child: IconButton(
              onPressed: _incrementCounter,
              icon: Icon(Icons.add, color: Colors.black, size: 16)
            )
          ) 
        ],
      )
    );
  }
}
```

**Penjelasan:** Teks menggunakan variabel dinamis $_counter agar nilainya selalu update, sementara parameter onPressed pada IconButton diarahkan untuk memicu fungsi _incrementCounter yang sudah dibuat sebelumnya setiap kali tombol tambah (+) ditekan.























