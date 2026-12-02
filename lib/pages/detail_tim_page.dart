import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_pas/models/team_model.dart';

class DetailTimPage extends StatefulWidget {
  final Team team;

  const DetailTimPage({super.key, required this.team});

  @override
  State<DetailTimPage> createState() => _DetailTimPageState();
}

class _DetailTimPageState extends State<DetailTimPage> {
  late Team team;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    team = widget.team;
    getDetailTim();
  }

  Future<void> getDetailTim() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://www.thesportsdb.com/api/v1/json/123/lookupteam.php?id=${widget.team.idTeam}',
        ),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final teams = data['teams'];

        if (teams != null && teams.isNotEmpty) {
          team = Team.fromJson(teams[0]);
        }
      }
    } catch (e) {
      debugPrint('Error: $e');
    }

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tim'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Image.network(
              team.strBadge,
              width: 150,
              height: 150,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.sports_soccer, size: 120);
              },
            ),

            const SizedBox(height: 20),

            Text(
              team.strTeam,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Informasi Tim',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.stadium),
                title: const Text('Stadion'),
                subtitle: Text(
                  team.strStadium.isEmpty ? 'Tidak tersedia' : team.strStadium,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Deskripsi Tim',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            if (isLoading)
              const CircularProgressIndicator()
            else
              Text(
                team.strDescriptionEn.isEmpty
                    ? 'Deskripsi tim tidak tersedia.'
                    : team.strDescriptionEn,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 15),
              ),
          ],
        ),
      ),
    );
  }
}
