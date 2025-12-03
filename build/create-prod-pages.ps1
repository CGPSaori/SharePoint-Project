# ---------------------------
# Create Empty Pages in Prod
# ---------------------------
# Purpose: Create empty pages in Prod that will be populated via React WebPart
# Author: Saori Shigehisa
# Date: Dec 2025

# ---------------------------
# Connect to PROD site
# ---------------------------
Write-Host "Connecting to Prod site..." -ForegroundColor Cyan
Connect-PnPOnline -Url "https://cgpinc.sharepoint.com/sites/TestSPFxHubSiteProd" -UseWebLogin

# ---------------------------
# List of pages to create
# ---------------------------
$pages = @(
    "OrganizationHome.aspx",
    "Find-it.aspx",
    "Who-we-are.aspx",
    "What's-happening.aspx",
    "Test-Info.aspx",
    "test-news.aspx",
    "Smart Guide.aspx",
    "Company Forms.aspx",
    "HR-Announcement.aspx",
    "Home.aspx"
)

# ---------------------------
# Create empty pages
# ---------------------------
Write-Host ""
Write-Host "Creating empty pages in Prod..." -ForegroundColor Yellow

foreach ($page in $pages) {
    try {
        Write-Host "  Creating: $page..." -NoNewline
        
        # Check if page already exists
        $existingPage = Get-PnPListItem -List "Site Pages" -Query "<View><Query><Where><Eq><FieldRef Name='FileLeafRef'/><Value Type='File'>$page</Value></Eq></Where></Query></View>"
        
        if ($existingPage) {
            Write-Host " [SKIP - Already exists]" -ForegroundColor Gray
        } else {
            # Create new empty page
            Add-PnPPage -Name $page -LayoutType Article -Publish | Out-Null
            Write-Host " [OK]" -ForegroundColor Green
        }
    }
    catch {
        Write-Host " [ERROR]" -ForegroundColor Red
        Write-Host "    Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Page creation completed!" -ForegroundColor Green
Write-Host "Next: Use React WebPart to copy content from Dev to these pages." -ForegroundColor Cyan
