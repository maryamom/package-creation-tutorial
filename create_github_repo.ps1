# Create GitHub repo and push - requires GITHUB_TOKEN env var (PAT with repo scope)
# Create token at: https://github.com/settings/tokens

param(
    [string]$RepoName = "package-creation-tutorial",
    [string]$Description = "Hi! PARIS - Python package tutorial (Poetry, pytest, Sphinx, pre-commit)"
)

$token = $env:GITHUB_TOKEN
if (-not $token) {
    Write-Host "ERROR: Set GITHUB_TOKEN environment variable with a GitHub Personal Access Token (repo scope)." -ForegroundColor Red
    Write-Host "Create one at: https://github.com/settings/tokens" -ForegroundColor Yellow
    exit 1
}

$headers = @{
    "Authorization" = "token $token"
    "Accept"        = "application/vnd.github.v3+json"
}

# Get current user
$user = Invoke-RestMethod -Uri "https://api.github.com/user" -Headers $headers -Method Get
$login = $user.login
Write-Host "GitHub user: $login"

# Create repo
$body = @{
    name        = $RepoName
    description = $Description
    private     = $false
    auto_init   = $false
} | ConvertTo-Json

try {
    $repo = Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Headers $headers -Method Post -Body $body -ContentType "application/json"
    Write-Host "Created repository: $($repo.html_url)" -ForegroundColor Green
} catch {
    if ($_.Exception.Response.StatusCode -eq 422) {
        Write-Host "Repository '$RepoName' may already exist. Adding remote and pushing anyway." -ForegroundColor Yellow
    } else { throw }
}

# Ensure we're in repo root
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptDir

# Add remote if not present
$remotes = git remote
if ($remotes -notcontains "origin") {
    git remote add origin "https://github.com/$login/${RepoName}.git"
    Write-Host "Added remote origin"
}

# Push using token (token not stored in git config; username:token for HTTPS)
$pushUrl = "https://${login}:${token}@github.com/${login}/${RepoName}.git"
$branch = git rev-parse --abbrev-ref HEAD
Write-Host "Pushing branch '$branch'..."
git push $pushUrl "${branch}:${branch}" 2>&1
if ($LASTEXITCODE -eq 0) {
    git branch --set-upstream-to=origin/$branch $branch 2>$null
    Write-Host "Done. Repo: https://github.com/$login/$RepoName" -ForegroundColor Green
} else {
    Write-Host "Push failed. You may need to run: git push -u origin $branch" -ForegroundColor Yellow
    exit 1
}
