#!/bin/bash
# Builds the prototype from homepage-mobile.src.html:
#   homepage-mobile.html  -> full-resolution images embedded (publish this)
#   preview/lowres.html   -> tiny images, small enough for the in-app browser preview
# Brand logos: drop <brand-slug>.png or .svg into assets/brands/
#   (honey, annabelle, peregrine, sf-jeans, rangmanch, ajile, people, bare-denim)
set -e
cd "$(dirname "$0")"
block() {
  printf '<script>window.IMG={'
  printf '"logo":"data:image/png;base64,%s",' "$(base64 -i assets/pantaloons-logo.png)"
  for f in "$1"/*.jpg; do
    printf '"%s":"data:image/jpeg;base64,%s",' "$(basename "$f" .jpg)" "$(base64 -i "$f")"
  done
  for f in assets/brands/*.png assets/brands/*.svg; do
    [ -e "$f" ] || continue
    case "$f" in *.svg) t="svg+xml";; *) t="png";; esac
    n=$(basename "$f"); n=${n%.*}
    printf '"brand-%s":"data:image/%s;base64,%s",' "$n" "$t" "$(base64 -i "$f")"
  done
  printf '};</script>\n'
}
tmp=$(mktemp -d)
block assets/web > "$tmp/full"
mkdir -p "$tmp/lo" preview
for f in assets/web/*.jpg; do sips --resampleWidth 160 -s formatOptions 40 "$f" --out "$tmp/lo/" >/dev/null; done
block "$tmp/lo" > "$tmp/low"
IMGFILE="$tmp/full" perl -0pe 'BEGIN{local $/;open my $fh,"<",$ENV{IMGFILE} or die;$b=<$fh>} s#<!--IMAGES-->#$b#' homepage-mobile.src.html > homepage-mobile.html
IMGFILE="$tmp/low" perl -0pe 'BEGIN{local $/;open my $fh,"<",$ENV{IMGFILE} or die;$b=<$fh>} s#<!--IMAGES-->#$b#' homepage-mobile.src.html > preview/lowres.html
rm -rf "$tmp"
ls -la homepage-mobile.html preview/lowres.html
