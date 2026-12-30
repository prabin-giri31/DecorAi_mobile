# DecorAI

DecorAI is a Flutter home-decor shopping and room-visualization app.

## Run and test

```shell
flutter pub get
flutter run
flutter analyze
flutter test
```

## Current app functionality

- Splash, onboarding, local login, and local sign-up flows.
- A customer dashboard with Explore, Design Room, Wishlist, and Profile tabs.
- A temporary local catalogue for bedsheets, curtains, carpets, galaicha,
  cushion covers, and pillow covers. Prices are displayed in NPR.
- Product search, category filters, product details, and an in-memory wishlist.

Catalogue records and their sample data are in `lib/models/product.dart` and
`lib/data/sample_catalog.dart`. Replace the sample data with API-backed records
when the shop catalogue service is available. Dashboard product and room
photography uses public Unsplash image URLs and displays a themed loading
indicator. If an image cannot be reached, the existing bundled bedroom image is
used as a temporary fallback. Onboarding illustrations remain bundled app
assets.

Authentication currently remains local and does not validate accounts against a
service. Room photo upload, product placement, and saved room designs require a
room-visualization backend/workflow; the Design Room tab reports that dependency
instead of simulating a completed design.
