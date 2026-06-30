#!/usr/bin/env bash
set -euo pipefail

IMG_DIR="/var/www/html/images"
UA="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36"
mkdir -p "$IMG_DIR"

log() {
  printf '\n[%s] %s\n' "$(date +%H:%M:%S)" "$1"
}

download_url() {
  local url="$1"
  local out="$2"
  curl -L --fail --silent --show-error \
    -A "$UA" \
    -H 'Accept: image/avif,image/webp,image/apng,image/*,*/*;q=0.8' \
    -o "$out" "$url"
}

wiki_image() {
  local title="$1"
  local out="$2"
  local encoded
  encoded=$(python3 - <<PY
import urllib.parse
print(urllib.parse.quote('''$title'''))
PY
)

  local img
  img=$(curl -L --silent --show-error \
    -A "$UA" \
    "https://en.wikipedia.org/api/rest_v1/page/summary/${encoded}" \
    | python3 -c 'import sys, json; data=json.load(sys.stdin); print(data.get("originalimage",{}).get("source") or data.get("thumbnail",{}).get("source") or "")')

  test -n "$img"
  download_url "$img" "$out"
}

itunes_image() {
  local term="$1"
  local out="$2"
  local encoded
  encoded=$(python3 - <<PY
import urllib.parse
print(urllib.parse.quote('''$term'''))
PY
)

  local img
  img=$(curl -L --silent --show-error \
    -A "$UA" \
    "https://itunes.apple.com/search?term=${encoded}&entity=song&limit=1&country=IN" \
 "https://itunes.apple.com/search?term=${encoded}&entity=song&limit=1&country=IN" \
    | python3 -c 'import sys, json; data=json.load(sys.stdin); r=data.get("results", []); print((r[0].get("artworkUrl100", "") if r else "").replace("100x100bb.jpg","600x600bb.jpg"))')

  test -n "$img"
  download_url "$img" "$out"
}

safe_get() {
  local label="$1"
  shift
  if "$@"; then
    echo "OK  - $label"
  else
    echo "MISS- $label"
    return 1
  fi
}

log "Downloading real artist photos"
safe_get "artist1 Pritam" wiki_image "Pritam Chakraborty" "$IMG_DIR/artist1.jpg"
safe_get "artist2 A.R. Rahman" wiki_image "A. R. Rahman" "$IMG_DIR/artist2.jpg"
safe_get "artist3 Arijit Singh" wiki_image "Arijit Singh" "$IMG_DIR/artist3.jpg"
safe_get "artist4 Sachin-Jigar" wiki_image "Sachin–Jigar" "$IMG_DIR/artist4.jpg"
safe_get "artist5 Vishal-Shekhar" wiki_image "Vishal–Shekhar" "$IMG_DIR/artist5.jpg"
safe_get "artist6 Atif Aslam" wiki_image "Atif Aslam" "$IMG_DIR/artist6.jpg"

log "Downloading real song covers"
safe_get "song1 Tum Hi Ho" itunes_image "Tum Hi Ho Arijit Singh" "$IMG_DIR/song1.jpg"
safe_get "song2 Jai Ho" itunes_image "Jai Ho A R Rahman" "$IMG_DIR/song2.jpg"
safe_get "song3 Kesariya" itunes_image "Kesariya Pritam Arijit Singh" "$IMG_DIR/song3.jpg"
safe_get "song4 Channa Mereya" itunes_image "Channa Mereya Pritam Arijit Singh" "$IMG_DIR/song4.jpg"
safe_get "song5 Tera Hone Laga Hoon" itunes_image "Tera Hone Laga Hoon Atif Aslam Pritam" "$IMG_DIR/song5.jpg"
safe_get "song6 Senorita" itunes_image "Senorita Zindagi Na Milegi Dobara" "$IMG_DIR/song6.jpg"

log "Fallback copies if any one image still fails"
for f in artist1.jpg artist2.jpg artist3.jpg artist4.jpg artist5.jpg artist6.jpg; do
  test -s "$IMG_DIR/$f" || cp -f "$IMG_DIR/artist3.jpg" "$IMG_DIR/$f"
done
for f in song1.jpg song2.jpg song3.jpg song4.jpg song5.jpg song6.jpg; do
  test -s "$IMG_DIR/$f" || cp -f "$IMG_DIR/song3.jpg" "$IMG_DIR/$f"
done

chmod 644 "$IMG_DIR"/*.jpg
chown -R www-data:www-data "$IMG_DIR" 2>/dev/null || true

log "Done. Hard refresh browser with Ctrl+Shift+R"
ls -lh "$IMG_DIR"/*.jpg