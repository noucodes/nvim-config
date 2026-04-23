# LazyVim External Dependencies Installer (Windows)
# Run as Administrator for best results
# Usage: .\install-lazyvim-deps.ps1

$ErrorActionPreference = "Continue"

function Print-Header {
    param($text)
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "  $text" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
}

function Check-Command {
    param($cmd)
    return $null -ne (Get-Command $cmd -ErrorAction SilentlyContinue)
}

function Install-WithWinget {
    param($id, $name)
    if (Check-Command winget) {
        Write-Host "Installing $name..." -ForegroundColor Yellow
        winget install --id $id --silent --accept-package-agreements --accept-source-agreements
    } else {
        Write-Host "winget not available. Please install $name manually." -ForegroundColor Red
    }
}

# ─── Check winget ────────────────────────────────────────────────────────────
Print-Header "Checking winget"
if (-not (Check-Command winget)) {
    Write-Host "winget is not installed. Please install App Installer from the Microsoft Store." -ForegroundColor Red
    exit 1
}
Write-Host "winget found." -ForegroundColor Green

# ─── Neovim ──────────────────────────────────────────────────────────────────
Print-Header "Neovim"
if (Check-Command nvim) {
    Write-Host "Neovim already installed: $(nvim --version | Select-Object -First 1)" -ForegroundColor Green
} else {
    Install-WithWinget "Neovim.Neovim" "Neovim"
}

# ─── Git ─────────────────────────────────────────────────────────────────────
Print-Header "Git"
if (Check-Command git) {
    Write-Host "Git already installed: $(git --version)" -ForegroundColor Green
} else {
    Install-WithWinget "Git.Git" "Git"
}

# ─── Node.js (required for LSPs, formatters, Copilot) ────────────────────────
Print-Header "Node.js"
if (Check-Command node) {
    Write-Host "Node.js already installed: $(node --version)" -ForegroundColor Green
} else {
    Install-WithWinget "OpenJS.NodeJS.LTS" "Node.js LTS"
}

# ─── Python (required for some LSPs and plugins) ─────────────────────────────
Print-Header "Python"
if (Check-Command python) {
    Write-Host "Python already installed: $(python --version)" -ForegroundColor Green
} else {
    Install-WithWinget "Python.Python.3.12" "Python 3.12"
}

# ─── ripgrep (required for Telescope live grep) ──────────────────────────────
Print-Header "ripgrep"
if (Check-Command rg) {
    Write-Host "ripgrep already installed: $(rg --version | Select-Object -First 1)" -ForegroundColor Green
} else {
    Install-WithWinget "BurntSushi.ripgrep.MSVC" "ripgrep"
}

# ─── fd (required for Telescope file finder) ─────────────────────────────────
Print-Header "fd"
if (Check-Command fd) {
    Write-Host "fd already installed: $(fd --version)" -ForegroundColor Green
} else {
    Install-WithWinget "sharkdp.fd" "fd"
}

# ─── lazygit (Git UI used by LazyVim) ────────────────────────────────────────
Print-Header "lazygit"
if (Check-Command lazygit) {
    Write-Host "lazygit already installed." -ForegroundColor Green
} else {
    Install-WithWinget "JesseDuffield.lazygit" "lazygit"
}

# ─── fzf (fuzzy finder) ──────────────────────────────────────────────────────
Print-Header "fzf"
if (Check-Command fzf) {
    Write-Host "fzf already installed: $(fzf --version)" -ForegroundColor Green
} else {
    Install-WithWinget "junegunn.fzf" "fzf"
}

# ─── gcc / make (for nvim-treesitter compilation) ────────────────────────────
Print-Header "GCC (via MSYS2)"
if (Check-Command gcc) {
    Write-Host "gcc already installed: $(gcc --version | Select-Object -First 1)" -ForegroundColor Green
} else {
    Write-Host "Installing MSYS2 (provides gcc/make for Treesitter)..." -ForegroundColor Yellow
    Install-WithWinget "MSYS2.MSYS2" "MSYS2"
    Write-Host "After MSYS2 installs, run in MSYS2 terminal:" -ForegroundColor Cyan
    Write-Host "  pacman -S mingw-w64-x86_64-gcc mingw-w64-x86_64-make" -ForegroundColor White
    Write-Host "Then add C:\msys64\mingw64\bin to your PATH." -ForegroundColor White
}

# ─── Nerd Font ────────────────────────────────────────────────────────────────
Print-Header "Nerd Font (JetBrainsMono)"
Write-Host "Installing JetBrainsMono Nerd Font..." -ForegroundColor Yellow
winget install --id DEVCOM.JetBrainsMonoNerdFont --silent --accept-package-agreements --accept-source-agreements
Write-Host "Set your terminal font to 'JetBrainsMono Nerd Font' after install." -ForegroundColor Cyan

# ─── Optional: cargo/rust (for some tools like stylua) ───────────────────────
Print-Header "Rust / Cargo (optional, for stylua etc.)"
if (Check-Command cargo) {
    Write-Host "Cargo already installed: $(cargo --version)" -ForegroundColor Green
} else {
    Write-Host "Rust not found. Install via: https://rustup.rs" -ForegroundColor Yellow
    Write-Host "Or run: winget install Rustlang.Rustup" -ForegroundColor White
}

# ─── npm globals (LSP servers commonly used) ─────────────────────────────────
Print-Header "npm Global Packages"
if (Check-Command npm) {
    Write-Host "Installing common LSP-related npm packages..." -ForegroundColor Yellow
    npm install -g neovim          # Python/Node provider for Neovim
    npm install -g tree-sitter-cli # Treesitter CLI
    Write-Host "npm globals installed." -ForegroundColor Green
} else {
    Write-Host "npm not found. Install Node.js first." -ForegroundColor Red
}

# ─── pip packages ─────────────────────────────────────────────────────────────
Print-Header "Python pip Packages"
if (Check-Command pip) {
    Write-Host "Installing pynvim (Python provider for Neovim)..." -ForegroundColor Yellow
    pip install pynvim
    Write-Host "pynvim installed." -ForegroundColor Green
} else {
    Write-Host "pip not found. Install Python first." -ForegroundColor Red
}

# ─── ascii-image-converter ───────────────────────────────────────────────────
Print-Header "ascii-image-converter"
if (Check-Command ascii-image-converter) {
    Write-Host "ascii-image-converter already installed." -ForegroundColor Green
} else {
    Install-WithWinget "TheZoraiz.ascii-image-converter" "ascii-image-converter"
}

# ─── Done ─────────────────────────────────────────────────────────────────────
Print-Header "All done!"
Write-Host "Restart your terminal, then open Neovim and run:" -ForegroundColor Green
Write-Host "  :checkhealth" -ForegroundColor White
Write-Host "to verify everything is set up correctly.`n" -ForegroundColor Green
