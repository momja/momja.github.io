echo "converting article images to AVIF + WebP"
python convert_images.py
python build.py --full $1
postcss style/tailwind.css -o static/tailwind.css
mkdir -p static/images
echo "copying resources"
cp -r images/*.pdf static/images/ 2>/dev/null || true
cp -r images/*.mp4 static/images/ 2>/dev/null || true
cp -r images/*.mov static/images/ 2>/dev/null || true
cp -r favicon/144x144.png static/favicon.png
cp -r rss.xml static/rss.xml

echo "Website is published locally at file://$(dirname $(realpath "$0"))/static/index.html"
mkdir -p static/exhibit_landing/art && cp src/exhibit_landing/art/exhibit.svg static/exhibit_landing/art/
cp src/exhibit_landing/focus.html static/exhibit_landing/focus.html
# The organization transfer moved the second project site off dizzard.net too.
mkdir -p static/jigsmith_landing/art
cp -R static/exhibit_landing/. static/jigsmith_landing/
cp src/exhibit_landing/art/exhibit.svg static/jigsmith_landing/art/jigsmith-favicon.svg
