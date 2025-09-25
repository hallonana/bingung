import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:line_icons/line_icons.dart';
import 'package:bingung/_routing/routes.dart';
import 'package:bingung/models/fruit.dart';
import 'package:bingung/utils/utils.dart';
import 'package:bingung/widgets/fruits.dart';
import 'package:bingung/map.dart';
import 'package:bingung/models/mahasiswa.dart';

class FruitAppHomePage extends StatefulWidget {
  @override
  _FruitAppHomePageState createState() => _FruitAppHomePageState();
}

class _FruitAppHomePageState extends State<FruitAppHomePage>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  late TabController tabController;

  // Data Profile (gunakan model Mahasiswa sebagai struktur data)
  Mahasiswa? profile;

  @override
  void initState() {
    super.initState();
    tabController = TabController(vsync: this, length: 4);
  }

  void onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: onTabTapped,
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0XFF558948),
        unselectedItemColor: Colors.grey.withOpacity(0.6),
        elevation: 0.0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.locationArrow),
            label: 'Location',
          ),
          BottomNavigationBarItem(
            icon: Icon(LineIcons.user),
            label: 'Profile',
          ),
        ],
      ),
      body: _getBody(_currentIndex),
    );
  }

  Widget _getBody(int index) {
    switch (index) {
      case 0:
        return _buildFirstPage();
      case 1:
        return _buildSecondPage();
      case 2:
        return _buildThirdPage();
      default:
        return const Center(child: Text("tidak ada halaman"));
    }
  }

  /// ---------------------- PAGE 1 -----------------------
  Widget _buildFirstPage() {
    return ListView(
      children: <Widget>[
        const SizedBox(height: 10.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const Padding(padding: EdgeInsets.only(left: 15.0)),
            Container(
              height: 50.0,
              width: MediaQuery.of(context).size.width * 0.8,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25.0),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(top: 15.0),
                  prefixIcon: Icon(
                    CupertinoIcons.search,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(LineIcons.star),
              onPressed: () {
                Navigator.pushNamed(context, cartViewRoute);
              },
            ),
          ],
        ),
        const SizedBox(height: 10.0),
        Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: Texts.header,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: TabBar(
            controller: tabController,
            indicatorColor: Colors.transparent,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey.withOpacity(0.6),
            isScrollable: true,
            tabs: <Widget>[
              Tab(child: TabText.tabText1),
              Tab(child: TabText.tabText2),
              Tab(child: TabText.tabText3),
              Tab(child: TabText.tabText4),
            ],
          ),
        ),
        SizedBox(
          height: 330.0,
          child: TabBarView(
            controller: tabController,
            children: <Widget>[
              FruitsWidget(),
              FruitsWidget(),
              FruitsWidget(),
              FruitsWidget(),
            ],
          ),
        ),
        const SizedBox(height: 10.0),
        Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: Texts.subHeader,
        ),
        const SizedBox(height: 10.0),
        SizedBox(
          height: 150.0,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: fruits.reversed
                .map((fruit) => _buildFruitCard(context, fruit))
                .toList(),
          ),
        )
      ],
    );
  }

  /// ---------------------- PAGE 2 -----------------------
  Widget _buildSecondPage() {
    return MapsSample();
  }

  /// ---------------------- PAGE 3 (PROFILE CRUD) -----------------------
  Widget _buildThirdPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: const Color(0XFF558948),
      ),
      body: _profileView(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0XFF558948),
        onPressed: () {
          _showProfileFormDialog(); // tambah / edit profile
        },
        child: const Icon(Icons.edit),
      ),
    );
  }

  // ---------------------- FRUIT CARD -----------------------
  Widget _buildFruitCard(BuildContext context, Fruit fruit) {
    return Padding(
      padding: const EdgeInsets.only(right: 2.5, left: 10.0),
      child: Stack(
        children: <Widget>[
          Container(
            height: 125,
            width: 125,
          ),
          Positioned(
            top: 7.0,
            child: Material(
              elevation: 10.0,
              borderRadius: BorderRadius.circular(10.0),
              shadowColor: Colors.white,
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '$detailsViewRoute',
                    arguments: fruit,
                  );
                },
                child: Container(
                  height: 110.0,
                  width: 125.0,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(fruit.imageBack),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                  ),
                  child: Column(
                    children: <Widget>[
                      const SizedBox(height: 10.0),
                      Container(
                        margin: const EdgeInsets.only(top: 25.0),
                        width: 150.0,
                        height: 35.0,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.1),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            fruit.price,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: Fonts.primaryFont,
                              fontSize: 17.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------- FORM PROFILE -----------------------
  void _showProfileFormDialog() {
    final TextEditingController namaCtrl =
        TextEditingController(text: profile?.nama ?? '');
    final TextEditingController emailCtrl =
        TextEditingController(text: profile?.email ?? '');
    final TextEditingController hpCtrl =
        TextEditingController(text: profile?.noHp ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(profile == null ? 'Tambah Profile' : 'Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: namaCtrl,
                decoration: const InputDecoration(labelText: "Nama")),
            TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: "Email")),
            TextField(
                controller: hpCtrl,
                decoration: const InputDecoration(labelText: "No HP")),
          ],
        ),
        actions: [
          if (profile != null)
            TextButton(
              child: const Text("Hapus", style: TextStyle(color: Colors.red)),
              onPressed: () {
                setState(() {
                  profile = null;
                });
                Navigator.pop(context);
              },
            ),
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0XFF558948)),
            child: Text(profile == null ? "Simpan" : "Update"),
            onPressed: () {
              setState(() {
                profile = Mahasiswa(
                  nama: namaCtrl.text,
                  email: emailCtrl.text,
                  noHp: hpCtrl.text,
                );
              });
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // ---------------------- TAMPILAN PROFILE -----------------------
  Widget _profileView() {
    if (profile == null) {
      return const Center(
          child: Text(
              "Belum ada data profile. Tekan tombol edit untuk menambahkan."));
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Foto profil (dummy kalau belum ada)
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              image: const DecorationImage(
                image: AssetImage('assets/images/aduhh.jpg'),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(60),
              boxShadow: const [BoxShadow(blurRadius: 7.0, color: Colors.black26)],
            ),
          ),
          const SizedBox(height: 20),

          // Nama
          Text(
            profile!.nama,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),

          // Info lainnya
          Text(
            "${profile!.email}\n${profile!.noHp}",
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
