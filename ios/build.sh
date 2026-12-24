#!/bin/bash

# Change to the iOS directory to ensure xcodebuild can find the project
cd "$(dirname "$0")"

rm -rf build/ReactNativeStaticServerPrebuilt.*

# For iOS Device
xcodebuild archive \
-scheme ReactNativeStaticServerPrebuilt \
-sdk iphoneos \
-configuration Release \
-destination 'generic/platform=iOS' \
-archivePath './build/ReactNativeStaticServerPrebuilt.framework-iphoneos.xcarchive' \
SKIP_INSTALL=NO \
BUILD_LIBRARIES_FOR_DISTRIBUTION=YES

# For Simulators
xcodebuild archive \
-scheme ReactNativeStaticServerPrebuilt \
-sdk iphonesimulator \
-configuration Release \
-destination 'generic/platform=iOS Simulator' \
-archivePath './build/ReactNativeStaticServerPrebuilt.framework-iphonesimulator.xcarchive' \
SKIP_INSTALL=NO \
BUILD_LIBRARIES_FOR_DISTRIBUTION=YES

# Create XCFramework
xcodebuild -create-xcframework \
-framework './build/ReactNativeStaticServerPrebuilt.framework-iphonesimulator.xcarchive/Products/Library/Frameworks/ReactNativeStaticServerPrebuilt.framework' \
-framework './build/ReactNativeStaticServerPrebuilt.framework-iphoneos.xcarchive/Products/Library/Frameworks/ReactNativeStaticServerPrebuilt.framework' \
-output './build/ReactNativeStaticServerPrebuilt.xcframework'
