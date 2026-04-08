#!/bin/bash

# Release Script for Sink Flutter App
# This script automates creating a new release

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Sink App Release Script${NC}"
echo ""

# Get version from user
read -p "Enter version number (e.g., 1.0.0): " VERSION

if [[ -z "$VERSION" ]]; then
    echo -e "${RED}❌ Version cannot be empty${NC}"
    exit 1
fi

# Validate version format (MAJOR.MINOR.PATCH)
if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo -e "${RED}❌ Invalid version format. Use MAJOR.MINOR.PATCH (e.g., 1.0.0)${NC}"
    exit 1
fi

# Ask for release type
echo ""
echo "Select release type:"
echo "  1) Unsigned (for testing)"
echo "  2) Signed (for production)"
read -p "Choice (1 or 2): " RELEASE_TYPE

if [[ "$RELEASE_TYPE" == "2" ]]; then
    TAG="v${VERSION}-signed"
    echo -e "${BLUE}📦 Creating signed release: ${TAG}${NC}"
else
    TAG="v${VERSION}"
    echo -e "${BLUE}📦 Creating unsigned release: ${TAG}${NC}"
fi

# Get current branch
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
echo -e "${BLUE}Current branch: ${CURRENT_BRANCH}${NC}"

# Check if there are uncommitted changes
if [[ -n $(git status -s) ]]; then
    echo -e "${RED}❌ You have uncommitted changes. Please commit or stash them first.${NC}"
    git status -s
    exit 1
fi

# Update version in pubspec.yaml
echo ""
echo -e "${BLUE}📝 Updating pubspec.yaml...${NC}"

# Calculate build number (count of tags + 1)
BUILD_NUMBER=$(git tag | wc -l | tr -d ' ')
BUILD_NUMBER=$((BUILD_NUMBER + 1))

# Update version in pubspec.yaml
sed -i.bak "s/^version:.*/version: ${VERSION}+${BUILD_NUMBER}/" pubspec.yaml
rm pubspec.yaml.bak

echo -e "${GREEN}✓ Updated to version: ${VERSION}+${BUILD_NUMBER}${NC}"

# Show the change
git diff pubspec.yaml

# Ask for confirmation
echo ""
read -p "Commit this change and create tag ${TAG}? (y/n): " CONFIRM

if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo -e "${RED}❌ Release cancelled${NC}"
    git checkout pubspec.yaml
    exit 1
fi

# Commit version bump
echo ""
echo -e "${BLUE}📝 Committing version bump...${NC}"
git add pubspec.yaml
git commit -m "chore: bump version to ${VERSION}+${BUILD_NUMBER}"

# Push commit
echo -e "${BLUE}🚀 Pushing to remote...${NC}"
git push origin "$CURRENT_BRANCH"

# Create and push tag
echo -e "${BLUE}🏷️  Creating tag ${TAG}...${NC}"
git tag -a "$TAG" -m "Release ${VERSION}"

echo -e "${BLUE}🚀 Pushing tag...${NC}"
git push origin "$TAG"

echo ""
echo -e "${GREEN}✅ Release ${TAG} created successfully!${NC}"
echo ""
echo -e "${BLUE}📊 Next steps:${NC}"
echo "  1. Monitor build: https://github.com/YOUR_USERNAME/SinkApp/actions"
echo "  2. Build time: ~15-20 minutes"
echo "  3. Files will be attached to: https://github.com/YOUR_USERNAME/SinkApp/releases/tag/${TAG}"
echo ""
echo -e "${BLUE}📦 Expected artifacts:${NC}"
echo "  - app-release.apk (Android APK)"
echo "  - app-release.aab (Android App Bundle)"
if [[ "$RELEASE_TYPE" == "2" ]]; then
    echo "  - sink-signed.ipa (iOS - Signed)"
else
    echo "  - sink-unsigned.ipa (iOS - Unsigned)"
fi
echo ""
echo -e "${GREEN}🎉 Done!${NC}"
