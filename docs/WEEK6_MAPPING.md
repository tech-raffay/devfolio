# Week 6 — Lists, Grids and Reusable Widgets

DevFolio now includes a complete product catalog while preserving the Profile, Settings, navigation and theme work from previous weeks.

## Requirement mapping

| Week 6 topic | Where it is demonstrated |
|---|---|
| `ListView` | The main vertically scrollable catalog in `catalog_screen.dart` |
| `ListView.builder` | `_buildList()` dynamically creates the optional list layout |
| `GridView` | The responsive catalog grid is a grid-based product collection |
| `GridView.builder` | `_buildGrid()` creates one card for every product |
| `Card` | `ProductCard` and `ProductListCard` both use Material cards |
| Custom widgets | `ProductCard`, `ProductListCard`, `_CatalogHero`, `_WeekSixStrip` and `_ViewToggle` |
| Reusable widgets | The same card classes receive different `Product` objects and callbacks |
| Model classes | `Product` in `lib/models/product.dart` |
| Dynamic data | The catalog is generated from data instead of writing four cards manually |
| `List<Map>` | `productRecords` in `lib/data/product_data.dart` |
| `List.map` | `productRecords.map(Product.fromMap)` creates the typed product list |
| Dart classes and objects | `Product.fromMap()` creates one Product object for each data Map |
| Product image, name and price | Displayed by both reusable product-card layouts |
| Short description | Shown below each product name |
| Favorite icon | Each product has an interactive heart icon stored in a `Set<String>` |
| Product Details screen | Tapping a card sends the selected Product through `/product-details` |

## Beginner explanation

`productRecords` is a `List<Map<String, Object>>`. Each Map contains the data for one item. `List.map()` calls `Product.fromMap()` to turn those flexible Maps into strongly typed Product objects.

`GridView.builder` and `ListView.builder` both receive `catalogProducts.length` as `itemCount`. Their `itemBuilder` functions receive an index, use it to select one Product, and pass that object into a reusable card. This avoids duplicated widget code.

The heart button adds or removes the product ID from `_favoriteIds`. Calling `setState()` rebuilds the catalog so the icon and favorite count update immediately.

## Data and screen flow

```text
List<Map<String, Object>>
        ↓ Product.fromMap()
List<Product>
        ↓ GridView.builder / ListView.builder
Reusable ProductCard
        ↓ Navigator.pushNamed(arguments: product)
ProductDetailsScreen
```
