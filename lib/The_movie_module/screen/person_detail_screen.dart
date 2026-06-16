import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:app2/The_movie_module/constants/movie_constants.dart';
import 'package:app2/The_movie_module/model/person_detail_model.dart';
import 'package:app2/The_movie_module/service/service.dart';

class PersonDetailScreen extends StatefulWidget {
  const PersonDetailScreen({
    super.key,
    required this.personId,
  });

  final String personId;

  @override
  State<PersonDetailScreen> createState() => _PersonDetailScreenState();
}

class _PersonDetailScreenState extends State<PersonDetailScreen> {
  final MovieService _service = MovieService();
  late Future<PersonDetailModel> _futurePerson;

  static const Color _pageBg = Color(0xFF151518);
  static const Color _cardBg = Color(0xFF25252A);

  @override
  void initState() {
    super.initState();
    _futurePerson = _service.getPerson(widget.personId);
  }

  Future<void> _retry() async {
    setState(() {
      _futurePerson = _service.getPerson(widget.personId);
    });
    await _futurePerson;
  }

  String _profileUrl(String? profilePath) {
    if (profilePath == null || profilePath.isEmpty) {
      return '';
    }
    return '$tmdbImageBaseUrl$profilePath';
  }

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) {
      return 'Not available';
    }
    return date;
  }

  String _genderLabel(int gender) {
    switch (gender) {
      case 1:
        return 'Female';
      case 2:
        return 'Male';
      default:
        return 'Not specified';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      appBar: AppBar(
        title: const Text('Person Detail'),
        backgroundColor: _pageBg,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _retry,
        child: FutureBuilder<PersonDetailModel>(
          future: _futurePerson,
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
                  const Icon(Icons.person_outline,
                      size: 72, color: Colors.white54),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load person',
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
                      onPressed: () => _retry(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ),
                ],
              );
            }

            final person = snapshot.data;
            if (person == null) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 140),
                  Center(
                    child: Text(
                      'No person found',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              );
            }

            final profileUrl = _profileUrl(person.profilePath);
            final alsoKnownAs = person.alsoKnownAs.take(5).toList();

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: profileUrl.isEmpty
                        ? Container(
                            color: Colors.black26,
                            child: const Icon(
                              Icons.person,
                              size: 80,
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
                                size: 80,
                                color: Colors.white54,
                              ),
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  elevation: 0,
                  color: _cardBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.white70),
                    title: Text(
                      person.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    subtitle: Text(
                      person.knownForDepartment.isNotEmpty
                          ? person.knownForDepartment
                          : 'Person',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                ),
                Card(
                  elevation: 0,
                  color: _cardBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      person.biography.isNotEmpty
                          ? person.biography
                          : 'No biography available',
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 0,
                        color: _cardBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.cake, color: Colors.white70),
                          title: Text(
                            _formatDate(person.birthday),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Card(
                        elevation: 0,
                        color: _cardBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          leading:
                              const Icon(Icons.wc, color: Colors.white70),
                          title: Text(
                            _genderLabel(person.gender),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        elevation: 0,
                        color: _cardBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.location_on,
                              color: Colors.white70),
                          title: Text(
                            person.placeOfBirth?.isNotEmpty == true
                                ? person.placeOfBirth!
                                : 'Not available',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Card(
                        elevation: 0,
                        color: _cardBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.star, color: Colors.white70),
                          title: Text(
                            person.popularity.toStringAsFixed(1),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (alsoKnownAs.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Card(
                    elevation: 0,
                    color: _cardBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: alsoKnownAs
                            .map(
                              (name) => Chip(
                                backgroundColor: Colors.black26,
                                label: Text(
                                  name,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Following ${person.name}')),
                    );
                  },
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('Follow'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
