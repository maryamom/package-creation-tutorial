# Create the GitHub repo and push

The script `create_github_repo.ps1` creates the repository on your GitHub account and pushes your code. You only need a **Personal Access Token (PAT)**.

## 1. Create a GitHub Personal Access Token

1. Open: **https://github.com/settings/tokens**
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Name it (e.g. "tp4 push"), choose expiration, and check the **`repo`** scope.
4. Generate the token and **copy it** (you won’t see it again).

## 2. Run the script with your token

In PowerShell, from the project folder (`tp4`):

```powershell
cd c:\Users\user\Downloads\tp4
$env:GITHUB_TOKEN = "paste_your_token_here"
.\create_github_repo.ps1
```

Or in one line (replace `YOUR_TOKEN` with your token):

```powershell
$env:GITHUB_TOKEN = "YOUR_TOKEN"; .\create_github_repo.ps1
```

This will:

- Create the repo **package-creation-tutorial** on your GitHub account
- Add `origin` as the remote
- Push the **master** branch

## 3. Enable GitHub Actions and Pages (optional)

- **Actions**: Already set up; they run on push. In the repo go to **Settings → Actions → General** and set **Workflow permissions** to "Read and write" so the docs workflow can deploy.
- **Pages**: In **Settings → Pages**, set **Source** to branch **gh-pages** and Save. Docs will be at `https://YOUR_USERNAME.github.io/package-creation-tutorial/`.

## Repo name / description

To use another name or description:

```powershell
.\create_github_repo.ps1 -RepoName "my-package" -Description "My description"
```
