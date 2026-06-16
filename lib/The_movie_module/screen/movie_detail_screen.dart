import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:app2/The_movie_module/constants/movie_constants.dart';
import 'package:app2/The_movie_module/model/movie_detail_model.dart';
import 'package:app2/The_movie_module/service/service.dart';
import 'package:app2/url_utill.dart';

class MovieDetailScreen extends StatefulWidget {
  final String movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final MovieService _service = MovieService();
  final UrlUtil _urlUtil = UrlUtil();

  late Future<MovieDetailModel> _futureMovie;

  static const Color _pageBg = Color(0xFFF6E9EE);
  static const Color _cardBg = Color(0xFFFFF8FA);
  static const Color _accent = Color(0xFFE08AA4);
  static const Color _mutedText = Color(0xFF6F5B63);

  @override
  void initState() {
    super.initState();
    _futureMovie = _service.get(widget.movieId);
  }

  Future<void> _reload() async {
    setState(() {
      _futureMovie = _service.get(widget.movieId);
    });
    await _futureMovie;
  }

  String _posterUrl(String? posterPath) {
    if (posterPath == null || posterPath.isEmpty) {
      return '';
    }
    return '$tmdbImageBaseUrl$posterPath';
  }

  Future<void> _openHomepage(MovieDetailModel movie) async {
    final homepage = movie.homepage?.trim();
    if (homepage == null || homepage.isEmpty) {
      return;
    }

    await _urlUtil.open(homepage);
  }

  String _formatReleaseDate(String? releaseDate) {
    if (releaseDate == null || releaseDate.isEmpty) {
      return 'Release date unavailable';
    }
    return releaseDate;
  }

  Widget _buildSkeletonLoading() {
    return Skeletonizer(
      enabled: true,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            width: double.infinity,
            height: 560,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: const Icon(Icons.movie),
                    title: const Text('Movie Title'),
                    subtitle: const Text('Movie tagline'),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Card(
                color: _accent,
                child: IconButton(
                  onPressed: () {},
                  icon: const FaIcon(
                    FontAwesomeIcons.play,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Movie overview goes here',
                style: const TextStyle(color: _mutedText),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('2026-06-10'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.star),
              title: const Text('8.0'),
              subtitle: const Text('10,000 votes'),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {},
            icon: const FaIcon(FontAwesomeIcons.play),
            label: const Text('WATCH NOW'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage(String error) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.movie_outlined, size: 72),
            const SizedBox(height: 16),
            Text(
              'Error $error',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                setState(() {
                  _futureMovie = _service.get(widget.movieId);
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('RETRY'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(MovieDetailModel? item) {
    if (item == null) {
      return const Center(child: Icon(Icons.list));
    }

    final posterUrl = _posterUrl(item.posterPath);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: const EdgeInsets.all(12),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: posterUrl.isEmpty
              ? Container(
                  width: double.infinity,
                  height: 560,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.movie, size: 72),
                )
              : CachedNetworkImage(
                  imageUrl: posterUrl,
                  placeholder: (_, __) => Container(
                    width: double.infinity,
                    height: 560,
                    color: Colors.grey.shade300,
                  ),
                  errorWidget: (_, __, ___) => Container(
                    width: double.infinity,
                    height: 560,
                    color: Colors.grey.shade400,
                    child: const Icon(Icons.broken_image_outlined, size: 72),
                  ),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 560,
                ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Card(
                color: _cardBg,
                child: ListTile(
                  leading: const Icon(Icons.movie),
                  title: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    item.tagline?.isNotEmpty == true
                        ? item.tagline!
                        : _formatReleaseDate(item.releaseDate),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Card(
              color: _accent,
              child: IconButton(
                onPressed: () => _openHomepage(item),
                icon: const FaIcon(FontAwesomeIcons.play, color: Colors.white),
              ),
            ),
          ],
        ),
        Card(
          color: _cardBg,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              item.overview.isEmpty ? 'No overview available' : item.overview,
              style: const TextStyle(color: _mutedText, height: 1.35),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Card(
                color: _cardBg,
                child: ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(_formatReleaseDate(item.releaseDate)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Card(
                color: _cardBg,
                child: ListTile(
                  leading: const Icon(Icons.star),
                  title: Text(item.voteAverage.toStringAsFixed(1)),
                  subtitle: Text('${item.voteCount} votes'),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: _accent,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: () => _openHomepage(item),
          icon: const FaIcon(FontAwesomeIcons.play),
          label: const Text('WATCH NOW'),
        ),
        if (item.genres.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: item.genres
                .map(
                  (genre) =>
                      Chip(backgroundColor: _cardBg, label: Text(genre.name)),
                )
                .toList(),
          ),
        ],
        const SizedBox(height: 24),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      appBar: AppBar(
        title: const Text('Movie Detail'),
        backgroundColor: _pageBg,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: FutureBuilder<MovieDetailModel>(
          future: _futureMovie,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return _buildSkeletonLoading();
            }

            if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                children: [
                  const SizedBox(height: 72),
                  _buildErrorMessage(snapshot.error.toString()),
                ],
              );
            }

            return _buildListView(snapshot.data);
          },
        ),
      ),
    );
  }
}
