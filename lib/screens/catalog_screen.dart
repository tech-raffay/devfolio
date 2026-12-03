import 'package:flutter/material.dart';

import '../data/product_data.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final Set<String> _favoriteIds = <String>{};
  bool _showGrid = true;

  void _toggleFavorite(Product product) {
    setState(() {
      if (_favoriteIds.contains(product.id)) {
        _favoriteIds.remove(product.id);
      } else {
        _favoriteIds.add(product.id);
      }
    });
  }

  void _openDetails(Product product) {
    Navigator.pushNamed(
      context,
      ProductDetailsScreen.routeName,
      arguments: product,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const Key('catalog-scroll-view'),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
      children: <Widget>[
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _CatalogHero(),
                const SizedBox(height: 14),
                const _WeekSixStrip(),
                const SizedBox(height: 26),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const Text(
                            '02 · COLLECTION',
                            style: TextStyle(
                              color: AppColors.orange,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Designed for focus',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                    ),
                    _ViewToggle(
                      showGrid: _showGrid,
                      onChanged: (bool showGrid) {
                        setState(() => _showGrid = showGrid);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${catalogProducts.length} essentials · '
                  '${_favoriteIds.length} favorites',
                  key: const Key('catalog-count'),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  child: _showGrid ? _buildGrid() : _buildList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGrid() {
    return LayoutBuilder(
      key: const ValueKey<String>('grid-view'),
      builder: (BuildContext context, BoxConstraints constraints) {
        final int columns = constraints.maxWidth >= 820
            ? 3
            : constraints.maxWidth >= 330
                ? 2
                : 1;

        return GridView.builder(
          key: const Key('product-grid'),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: catalogProducts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: columns == 1 ? 390 : 328,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (BuildContext context, int index) {
            final Product product = catalogProducts[index];
            return ProductCard(
              product: product,
              isFavorite: _favoriteIds.contains(product.id),
              onFavoriteToggle: () => _toggleFavorite(product),
              onTap: () => _openDetails(product),
            );
          },
        );
      },
    );
  }

  Widget _buildList() {
    return ListView.builder(
      key: const Key('product-list'),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: catalogProducts.length,
      itemBuilder: (BuildContext context, int index) {
        final Product product = catalogProducts[index];
        return ProductListCard(
          product: product,
          isFavorite: _favoriteIds.contains(product.id),
          onFavoriteToggle: () => _toggleFavorite(product),
          onTap: () => _openDetails(product),
        );
      },
    );
  }
}

class _CatalogHero extends StatelessWidget {
  const _CatalogHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(27),
      decoration: BoxDecoration(
        color: AppColors.orange,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            '01 · WEEK 06',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Tools for better\ncreative work.',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.white,
                  fontSize: 43,
                ),
          ),
          const SizedBox(height: 13),
          const Text(
            'A curated collection built with dynamic data, reusable widgets '
            'and responsive Flutter grids.',
            style: TextStyle(
              color: Color(0xFFFFE4D7),
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekSixStrip extends StatelessWidget {
  const _WeekSixStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: const FittedBox(
        child: Text(
          'LISTS  ·  GRIDS  ·  MODELS  ·  REUSABLE WIDGETS',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.showGrid, required this.onChanged});

  final bool showGrid;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            key: const Key('show-grid'),
            onPressed: () => onChanged(true),
            tooltip: 'Grid view',
            style: IconButton.styleFrom(
              backgroundColor: showGrid ? AppColors.ink : Colors.transparent,
              foregroundColor: showGrid
                  ? AppColors.white
                  : Theme.of(context).colorScheme.onSurface,
            ),
            icon: const Icon(Icons.grid_view_rounded, size: 19),
          ),
          IconButton(
            key: const Key('show-list'),
            onPressed: () => onChanged(false),
            tooltip: 'List view',
            style: IconButton.styleFrom(
              backgroundColor: showGrid ? Colors.transparent : AppColors.ink,
              foregroundColor: showGrid
                  ? Theme.of(context).colorScheme.onSurface
                  : AppColors.white,
            ),
            icon: const Icon(Icons.view_agenda_outlined, size: 19),
          ),
        ],
      ),
    );
  }
}
