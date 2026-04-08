# Release Script for Sink Flutter App (PowerShell)
# This script automates creating a new release

param(
    [string]$Version = "",
    [switch]$Signed = $false
)

function Write-ColorOutput {
    param(
        [string]$Message,
        [string]$Color = "White"
    )
    Write-Host $Message -ForegroundColor $Color
}

Write-ColorOutput "🚀 Sink App Release Script" "Blue"
Write-Host ""

# Get version from user if not provided
if ([string]::IsNullOrEmpty($Version)) {
    $Version = Read-Host "Enter version number (e.g., 1.0.0)"
}

if ([string]::IsNullOrEmpty($Version)) {
    Write-ColorOutput "❌ Version cannot be empty" "Red"
    exit 1
}

# Validate version format (MAJOR.MINOR.PATCH)
if ($Version -notmatch '^\d+\.\d+\.\d+$') {
    Write-ColorOutput "❌ Invalid version format. Use MAJOR.MINOR.PATCH (e.g., 1.0.0)" "Red"
    exit 1
}

# Ask for release type if not specified
if (-not $Signed -and [string]::IsNullOrEmpty($PSBoundParameters['Signed'])) {
    Write-Host ""
    Write-Host "Select release type:"
    Write-Host "  1) Unsigned (for testing)"
    Write-Host "  2) Signed (for production)"
    $choice = Read-Host "Choice (1 or 2)"
    $Signed = ($choice -eq "2")
}

if ($Signed) {
    $tag = "v$Version-signed"
    Write-ColorOutput "📦 Creating signed release: $tag" "Blue"
} else {
    $tag = "v$Version"
    Write-ColorOutput "📦 Creating unsigned release: $tag" "Blue"
}

# Get current branch
$currentBranch = git rev-parse --abbrev-ref HEAD
Write-ColorOutput "Current branch: $currentBranch" "Blue"

# Check if there are uncommitted changes
$gitStatus = git status -s
if ($gitStatus) {
    Write-ColorOutput "❌ You have uncommitted changes. Please commit or stash them first." "Red"
    git status -s
    exit 1
}

# Update version in pubspec.yaml
Write-Host ""
Write-ColorOutput "📝 Updating pubspec.yaml..." "Blue"

# Calculate build number (count of tags + 1)
$buildNumber = (git tag | Measure-Object).Count + 1

# Read and update pubspec.yaml
$pubspecPath = "pubspec.yaml"
$pubspecContent = Get-Content $pubspecPath -Raw
$pubspecContent = $pubspecContent -replace 'version:.*', "version: $Version+$buildNumber"
Set-Content -Path $pubspecPath -Value $pubspecContent -NoNewline

Write-ColorOutput "✓ Updated to version: $Version+$buildNumber" "Green"

# Show the change
git diff pubspec.yaml

# Ask for confirmation
Write-Host ""
$confirm = Read-Host "Commit this change and create tag $tag ? (y/n)"

if ($confirm -ne "y" -and $confirm -ne "Y") {
    Write-ColorOutput "❌ Release cancelled" "Red"
    git checkout pubspec.yaml
    exit 1
}

# Commit version bump
Write-Host ""
Write-ColorOutput "📝 Committing version bump..." "Blue"
git add pubspec.yaml
git commit -m "chore: bump version to $Version+$buildNumber"

# Push commit
Write-ColorOutput "🚀 Pushing to remote..." "Blue"
git push origin $currentBranch

# Create and push tag
Write-ColorOutput "🏷️  Creating tag $tag..." "Blue"
git tag -a $tag -m "Release $Version"

Write-ColorOutput "🚀 Pushing tag..." "Blue"
git push origin $tag

Write-Host ""
Write-ColorOutput "✅ Release $tag created successfully!" "Green"
Write-Host ""
Write-ColorOutput "📊 Next steps:" "Blue"
Write-Host "  1. Monitor build: https://github.com/YOUR_USERNAME/SinkApp/actions"
Write-Host "  2. Build time: ~15-20 minutes"
Write-Host "  3. Files will be attached to: https://github.com/YOUR_USERNAME/SinkApp/releases/tag/$tag"
Write-Host ""
Write-ColorOutput "📦 Expected artifacts:" "Blue"
Write-Host "  - app-release.apk (Android APK)"
Write-Host "  - app-release.aab (Android App Bundle)"
if ($Signed) {
    Write-Host "  - sink-signed.ipa (iOS - Signed)"
} else {
    Write-Host "  - sink-unsigned.ipa (iOS - Unsigned)"
}
Write-Host ""
Write-ColorOutput "🎉 Done!" "Green"
