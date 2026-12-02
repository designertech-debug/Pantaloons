# Pantaloons app: clickable mobile prototype

Pitch concept for the Pantaloons app redesign, in a Zara-led editorial visual language. It is one self-contained HTML page (414pt mobile) with a hash router. All products, prices, people and store details are sample content. No payment is taken.

**Live:** https://pantaloons-prototype.vercel.app

## Homepage (9 sections)

1. Home banner: shoppable campaign cover
2. AI chat and call: Ask Pantaloons input, plus Emily and Eric as AI stylists
3. Categories + Brands: category shortcuts and brand logos
4. Discover: Trend / Occasion / Mood
5. Still not sure what to wear?: Build a look, then occasion edits
6. Labels: Our labels / Brands we love
7. Store: pick up, ship from store, return, Reserve & Try, Store Mode
8. Greencard: live points
9. Still looking?: AI stylist chat

The journey pages are shop listing, product, AI stylist chat and call, build a look, wardrobe, profile and style profile, Find My Fit, wishlist, bag, checkout, order, explore and stores.

## Files

- `homepage-mobile.src.html`: the source. Edit this one.
- `build.sh`: embeds the images into the page and writes `homepage-mobile.html`.
- `homepage-mobile.html`: the built page.
- `pantaloons-prototype/`: the Vercel deploy folder (`index.html` is a copy of the built page).
- `assets/web/`: web-sized images that get embedded. `assets/gen/`: full-resolution originals. `assets/old/`: retired banner. `assets/brands/`: brand logo files go here, named after each brand (`honey`, `annabelle`, `peregrine`, `sf-jeans`, `rangmanch`, `ajile`, `people`, `bare-denim`), as `.png` or `.svg`.

## Build and deploy

```bash
bash build.sh
cp homepage-mobile.html pantaloons-prototype/index.html
cd pantaloons-prototype && vercel deploy --prod
```
