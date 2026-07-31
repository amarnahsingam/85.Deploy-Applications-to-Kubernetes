# ==========================================================
# Backend Project Structure Creator
# Run this script from inside the "backend" folder
# ==========================================================

Write-Host "`nCreating Backend Project Structure..." -ForegroundColor Cyan

# Define project structure
$structure = @{
    "config" = @(
        "db.js",
        "jwt.js"
    )

    "controllers" = @(
        "authController.js",
        "productController.js",
        "cartController.js",
        "orderController.js",
        "userController.js"
    )

    "middleware" = @(
        "authMiddleware.js",
        "errorMiddleware.js",
        "validateMiddleware.js"
    )

    "models" = @(
        "User.js",
        "Product.js",
        "Cart.js",
        "Order.js"
    )

    "routes" = @(
        "authRoutes.js",
        "productRoutes.js",
        "cartRoutes.js",
        "orderRoutes.js",
        "userRoutes.js"
    )

    "utils" = @(
        "response.js",
        "logger.js"
    )
}

$createdFolders = 0
$createdFiles = 0
$skippedFolders = 0
$skippedFiles = 0

# Create folders and files
foreach ($folder in $structure.Keys) {

    if (!(Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder | Out-Null
        Write-Host "[Created Folder] $folder" -ForegroundColor Green
        $createdFolders++
    }
    else {
        Write-Host "[Exists] Folder: $folder" -ForegroundColor Yellow
        $skippedFolders++
    }

    foreach ($file in $structure[$folder]) {

        $filePath = Join-Path $folder $file

        if (!(Test-Path $filePath)) {
            New-Item -ItemType File -Path $filePath | Out-Null
            Write-Host "    + Created File: $filePath" -ForegroundColor Green
            $createdFiles++
        }
        else {
            Write-Host "    - Exists: $filePath" -ForegroundColor DarkYellow
            $skippedFiles++
        }
    }
}

# Root files
$rootFiles = @(
    "app.js",
    "server.js",
    "package.json",
    ".env.example",
    "Dockerfile",
    ".gitignore"
)

foreach ($file in $rootFiles) {

    if (!(Test-Path $file)) {
        New-Item -ItemType File -Path $file | Out-Null
        Write-Host "[Created File] $file" -ForegroundColor Green
        $createdFiles++
    }
    else {
        Write-Host "[Exists] File: $file" -ForegroundColor Yellow
        $skippedFiles++
    }
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Project Structure Check Completed" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Folders Created : $createdFolders"
Write-Host "Folders Skipped : $skippedFolders"
Write-Host "Files Created   : $createdFiles"
Write-Host "Files Skipped   : $skippedFiles"
Write-Host "==========================================" -ForegroundColor Cyan