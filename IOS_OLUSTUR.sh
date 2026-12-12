#!/bin/bash
set -e
echo "=================================================="
echo " ES MOBILYA DESIGN - IPHONE / IPAD (XCODE) KURULUM"
echo "=================================================="
npm install
if [ ! -d "ios" ]; then
  npx cap add ios
fi
mkdir -p ios/App/App/Assets.xcassets/AppIcon.appiconset
cp -f AppIcon.appiconset/* ios/App/App/Assets.xcassets/AppIcon.appiconset/
npx cap sync ios
npx cap open ios
