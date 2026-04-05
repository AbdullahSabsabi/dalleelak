import 'dart:ui';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:daleelak/features/places/presentation/cubit/place_cubit.dart';
import 'package:daleelak/features/places/presentation/cubit/place_state.dart';
import 'package:daleelak/features/places/domain/models/place.dart';
import 'package:daleelak/features/favourite/presentation/cubit/favorite_cubit.dart';
import 'package:daleelak/features/favourite/presentation/cubit/favorite_state.dart';
import 'package:daleelak/features/places/presentation/screens/place_detailes_screen.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = "الكل";
  String selectedCity = "الكل";
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<PlaceCubit>().getAllPlaces();
    context.read<FavoriteCubit>().loadFavorites();
  }

  void _runFilter({double? currentLat, double? currentLng}) {
    context.read<PlaceCubit>().filterPlaces(
      query: _searchController.text,
      category: selectedCategory,
      city: selectedCity,
      currentLat: currentLat,
      currentLng: currentLng,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: colorScheme.primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colorScheme.primary,
                          colorScheme.primaryContainer,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: -20,
                    top: 20,
                    child: Icon(
                      Icons.explore_rounded,
                      size: 200,
                      color: Colors.white.withOpacity(0.08),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 50,
                    ),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "استكشف سوريا",
                                  style: theme.textTheme.headlineLarge
                                      ?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w900,
                                      ),
                                ),
                                const SizedBox(width: 15),
                                SizedBox(
                                  height: 25,
                                  width: 40,
                                  child: CountryFlag.fromCountryCode('SY'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "أفضل الأماكن السياحية والخدمية بين يديك",
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: 20),

                        Expanded(
                          child: Icon(
                            Icons.location_on_rounded,
                            size: 100,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  _buildSearchBar(colorScheme, isDark),
                  const SizedBox(height: 16),
                  _buildCityFilterContainer(colorScheme, isDark),
                  const SizedBox(height: 16),
                  _buildQuickActions(colorScheme, isDark),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "تصنيفات الأماكن",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),
                _buildCategories(colorScheme),
                const SizedBox(height: 24),
              ],
            ),
          ),

          BlocBuilder<PlaceCubit, PlaceState>(
            builder: (context, state) {
              if (state is PlaceLoading) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (state is PlaceLoaded) {
                if (state.places.isEmpty) {
                  return const SliverFillRemaining(
                    child: NoSearchResultsState(),
                  );
                }
                return SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildPlaceCard(
                        state.places[index],
                        colorScheme,
                        theme,
                        isDark,
                      ),
                      childCount: state.places.length,
                    ),
                  ),
                );
              }
              return const SliverToBoxAdapter(child: SizedBox());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(ColorScheme colorScheme, bool isDark) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.grey[900]?.withOpacity(0.85)
            : Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black54 : Colors.black26,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _runFilter(),
              decoration: InputDecoration(
                fillColor: isDark
                    ? Colors.grey[900]?.withOpacity(0.85)
                    : Colors.white.withOpacity(0.9),
                hintText: "ابحث عن مطعم، فندق، أو مكان أثري...",
                hintStyle: TextStyle(
                  color: isDark ? Colors.white54 : Colors.black54,
                ),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCityFilterContainer(ColorScheme colorScheme, bool isDark) {
    final cities = [
      "الكل",
      "حلب",
      "دمشق",
      "حمص",
      "اللاذقية",
      "طرطوس",
      "حماة",
      "ادلب",
      "درعا",
      "القنيطرة",
      "ريف دمشق",
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          " تصفية حسب المدينة :   ",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.grey[900]?.withOpacity(0.85)
                : Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black54 : Colors.black26,
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedCity,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: colorScheme.primary,
              ),
              items: cities
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) {
                setState(() => selectedCity = val!);
                _runFilter();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(ColorScheme colorScheme, bool isDark) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.secondaryContainer,
          foregroundColor: colorScheme.onSecondaryContainer,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () async {
          Position pos = await Geolocator.getCurrentPosition();
          _runFilter(currentLat: pos.latitude, currentLng: pos.longitude);
        },
        icon: const Icon(Icons.near_me_rounded),
        label: const Text(
          " الأقرب لموقعي الآن",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildCategories(ColorScheme colorScheme) {
    final categories = ["الكل", "مطاعم", "كافيهات", "تاريخي", "حدائق", "فنادق"];
    final icons = [
      Icons.all_inclusive,
      Icons.restaurant_rounded,
      Icons.local_cafe_rounded,
      Icons.account_balance_rounded,
      Icons.park_rounded,
      Icons.hotel_rounded,
    ];

    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedCategory == categories[index];
          return Padding(
            padding: const EdgeInsets.only(left: 10),
            child: ChoiceChip(
              label: Row(
                children: [
                  Icon(
                    icons[index],
                    size: 16,
                    color: isSelected ? Colors.white : colorScheme.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(categories[index]),
                ],
              ),
              selected: isSelected,
              onSelected: (_) {
                setState(() => selectedCategory = categories[index]);
                _runFilter();
              },
              selectedColor: colorScheme.primary,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlaceCard(
    Place place,
    ColorScheme colorScheme,
    ThemeData theme,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PlaceDetailsScreen(place: place)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black54 : Colors.black26,
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              child: Stack(
                children: [
                  Hero(
                    tag: place.id,
                    child: Image.network(
                      place.imageUrl ?? '',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 200,
                        color: colorScheme.surfaceVariant,
                        child: Icon(
                          Icons.image_not_supported_rounded,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 15,
                    right: 15,
                    child: _buildGlassFavoriteButton(place),
                  ),
                  Positioned(
                    bottom: 15,
                    left: 15,
                    child: _buildRatingBadge(place),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          place.name,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              size: 16,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(place.city, style: theme.textTheme.bodyMedium),
                            const SizedBox(width: 12),
                            Icon(
                              Icons.category_rounded,
                              size: 16,
                              color: colorScheme.secondary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              place.category ?? "سياحة",
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: colorScheme.outline,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassFavoriteButton(Place place) {
    return BlocBuilder<FavoriteCubit, FavoriteState>(
      builder: (context, state) {
        final isFav = context.read<FavoriteCubit>().isFavorite(place.id);
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              color: Colors.white.withAlpha(150),
              child: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () =>
                    context.read<FavoriteCubit>().toggleFavorite(place.id),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRatingBadge(Place place) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.black.withOpacity(0.7),
            Colors.black.withOpacity(0.5),
          ],
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
          const SizedBox(width: 4),
          Text(
            place.averageRating.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class NoSearchResultsState extends StatelessWidget {
  const NoSearchResultsState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          theme.primaryColor.withOpacity(isDark ? 0.12 : 0.06),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Lottie.asset(
                    'assets/animations/empty box (1).json',
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.search_off_rounded,
                      size: 120,
                      color: theme.primaryColor.withOpacity(0.2),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                "لم نجد ما تبحث عنه!",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
