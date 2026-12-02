import 'package:flutter/material.dart';
import 'package:flutter_application_pas/pages/detail_tim_page.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_pas/models/team_model.dart';

class FeatPage extends StatefulWidget {
  const FeatPage({super.key});

  @override
  State<FeatPage> createState() => _FeatPageState();
}

class _FeatPageState extends State<FeatPage> {
  List<Team> teams = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getTeams();
  }

  Future<void> getTeams() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League',
        ),
      );

      if (response.statusCode == 200) {
        final model = premierLeagueModelFromJson(response.body);

        if (!mounted) return;

        setState(() {
          teams = model.teams;
          isLoading = false;
        });
      } else {
        if (!mounted) return;

        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (teams.isEmpty) {
      return const Center(child: Text('Data klub tidak ditemukan'));
    }

    return ListView.builder(
      itemCount: teams.length,
      itemBuilder: (context, index) {
        final team = teams[index];

        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            leading: Image.network(
              team.strBadge,
              width: 50,
              height: 50,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.sports_soccer);
              },
            ),
            title: Text(team.strTeam),
            subtitle: Text(team.strStadium),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return DetailTimPage(team: team);
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
