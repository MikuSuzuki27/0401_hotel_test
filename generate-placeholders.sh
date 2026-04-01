#!/bin/bash
# Generate placeholder SVG images for development

DIR="images"

create_svg() {
  local file="$1"
  local w="$2"
  local h="$3"
  local bg="$4"
  local label="$5"

  cat > "$DIR/$file" <<SVGEOF
<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}">
  <rect width="100%" height="100%" fill="${bg}"/>
  <text x="50%" y="50%" text-anchor="middle" dominant-baseline="middle" font-family="serif" font-size="18" fill="rgba(255,255,255,0.5)">${label}</text>
</svg>
SVGEOF
}

create_svg "hero.jpg" 1920 1080 "#4a5a2e" "Hero - 季節のお料理"
create_svg "concept-main.jpg" 800 600 "#3a5a4e" "渓流"
create_svg "concept-sub1.jpg" 400 300 "#5a6a5e" "客室"
create_svg "concept-sub2.jpg" 400 300 "#4a6a3e" "庭園"
create_svg "facilities-hero.jpg" 1920 800 "#5a5040" "ラウンジ"
create_svg "facilities-1.jpg" 400 533 "#6a6050" "エントランス"
create_svg "facilities-2.jpg" 400 533 "#5a5a4a" "客室"
create_svg "lounge.jpg" 1920 700 "#4a4030" "ラウンジ全景"
create_svg "restaurant-wide.jpg" 1920 800 "#3a5a2e" "レストラン - 森の眺め"
create_svg "dish-1.jpg" 500 500 "#6a5a3a" "前菜"
create_svg "dish-2.jpg" 500 500 "#5a4a2a" "メインディッシュ"
create_svg "restaurant-interior.jpg" 600 450 "#4a4a3a" "レストラン内観"
create_svg "dessert.jpg" 600 450 "#7a6a4a" "デザート"
create_svg "room-detail.jpg" 600 450 "#5a5a4a" "客室ディテール"
create_svg "reserve-1.jpg" 400 400 "#4a4a4a" "客室"
create_svg "reserve-2.jpg" 400 400 "#3a4a4a" "温泉"
create_svg "reserve-3.jpg" 400 400 "#5a4a3a" "料理"
create_svg "map.jpg" 800 600 "#d5cfc5" "アクセスマップ"
create_svg "insta-1.jpg" 400 400 "#5a6a3e" "Instagram"
create_svg "insta-2.jpg" 400 400 "#6a5a4e" "Instagram"
create_svg "insta-3.jpg" 400 400 "#4a5a5e" "Instagram"
create_svg "insta-4.jpg" 400 400 "#5a5040" "Instagram"
create_svg "insta-5.jpg" 400 400 "#3a5a3e" "Instagram"
create_svg "insta-6.jpg" 400 400 "#6a6050" "Instagram"
create_svg "cta-bg.jpg" 1920 800 "#2a3a1a" "森"

echo "Placeholder images generated in $DIR/"
