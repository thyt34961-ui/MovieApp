import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:app2/The_movie_module/constants/movie_constants.dart';
import 'package:app2/The_movie_module/model/person_model.dart';
import 'package:app2/The_movie_module/screen/person_detail_screen.dart';
import 'package:app2/The_movie_module/service/service.dart';

class PersonScreen extends StatefulWidget {
  const PersonScreen({super.key});

  @override
  State<PersonScreen> createState() => _PersonScreenState();
}

class _PersonScreenState extends State<PersonScreen> {
  final MovieService _service = MovieService();
  late Future<PersonPopularModel> _futurePeople = _loadPeople();

  static const Color _pageBg = Color(0xFF151518);
  static const Color _cardBg = Color(0xFF25252A);

  Future<PersonPopularModel> _loadPeople() => _service.readPeople();

  void _retry() {
    setState(() {
      _futurePeople = _loadPeople();
    });
  }

  String _profileUrl(String? profilePath) {
    if (profilePath == null || profilePath.isEmpty) {
      return '';
    }
    return '$tmdbImageBaseUrl$profilePath';
  }

  String _knownForText(PersonResult person) {
    final titles = person.knownFor
        .map((item) => item.title)
        .where((title) => title.trim().isNotEmpty)
        .take(3)
        .toList();

    if (titles.isEmpty) {
      return 'Known for unavailable';
    }

    return titles.join(', ');
  }

  void _openDetail(PersonResult person) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PersonDetailScreen(
          personId: person.id.toString(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      appBar: AppBar(
        title: const Text('People'),
        backgroundColor: _pageBg,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _retry();
          await _futurePeople;
        },
        child: FutureBuilder<PersonPopularModel>(
          future: _futurePeople,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                children: [
                  const SizedBox(height: 72),
                  const Icon(
                    Icons.person_outline,
                    size: 72,
                    color: Colors.white54,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load people',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    snapshot.error.toString(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: FilledButton.icon(
                      onPressed: _retry,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ),
                ],
              );
            }

            final people = snapshot.data?.results ?? const <PersonResult>[];
            if (people.isEmpty) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 140),
                  Center(
                    child: Text(
                      'No people found',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              );
            }

            return GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 290,
              ),
              itemCount: people.length,
              itemBuilder: (context, index) {
                final person = people[index];
                final profileUrl = _profileUrl(person.profilePath);

                return Material(
                  color: _cardBg,
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _openDetail(person),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(18),
                            ),
                            child: profileUrl.isEmpty
                                ? Container(
                                    color: Colors.black26,
                                    child: const Icon(
                                      Icons.person,
                                      size: 48,
                                      color: Colors.white54,
                                    ),
                                  )
                                : CachedNetworkImage(
                                    imageUrl: profileUrl,
                                    fit: BoxFit.cover,
                                    placeholder: (_, __) => Container(
                                      color: Colors.black26,
                                    ),
                                    errorWidget: (_, __, ___) => Container(
                                      color: Colors.black26,
                                      child: const Icon(
                                        Icons.broken_image_outlined,
                                        color: Colors.white54,
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 10, 8, 2),
                          child: Text(
                            person.name,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 2),
                          child: Text(
                            person.knownForDepartment?.isNotEmpty == true
                                ? person.knownForDepartment!
                                : 'Person',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
                          child: Text(
                            _knownForText(person),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: FilledButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Person button pressed')),
            );
          },
          icon: const Icon(Icons.person_add_alt_1),
          label: const Text('Add Person'),
        ),
      ),
    );
  }
}
