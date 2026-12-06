#!/usr/bin/env bash

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$REPO_DIR/scripts/colors.sh"

# --- Parse flags ---
PROFILE="base"
AUTO_YES=false
for arg in "$@"; do
  case "$arg" in
  --all) PROFILE="all" ;;
  --base) PROFILE="base" ;;
  --dry-run) DRY_RUN=true ;;
  --yes | --auto) AUTO_YES=true ;;
  esac
done

echo -e "${MAGENTA}"
echo "=========================================="
echo "  NIRI DOTFILES INSTALLER"
echo "  Profile: $PROFILE"
$DRY_RUN && echo "  Mode: DRY RUN (no changes)"
echo "=========================================="
echo -e "${NC}"

run() {
  if $DRY_RUN; then
    echo -e "${YELLOW}[DRY] $*${NC}"
  else
    "$@"
  fi
}

# --- Phase 1: Install Paru (AUR helper) ---
echo -e "\n${YELLOW}--- Phase 1: Paru ---${NC}"
if ! command -v paru > /dev/null; then
  echo "Installing paru..."
  run sudo pacman -S --needed --noconfirm base-devel
  # Pin to known-good tag (update when needed)
  PARU_TAG="v2.2.1"
  run git clone https://aur.archlinux.org/paru.git /tmp/paru
  (cd /tmp/paru && git checkout "$PARU_TAG" && run makepkg -si)
else
  echo -e "${GREEN}[OK] paru${NC}"
fi

# Helper: install package list with optional auto-confirm
install_pkglist() {
  local list_file=$1
  local label=$2
  echo "Installing $label packages..."
  echo "Packages to install:"
  cat "$list_file"
  if $AUTO_YES; then
    echo "Auto-confirm enabled, proceeding..."
    run paru -S --needed --noconfirm - < "$list_file"
    return
  fi
  read -rp "Proceed with installation? (y/n): " confirm
  if [[ "$confirm" =~ ^[Yy]$ ]]; then
    run paru -S --needed - < "$list_file"
  else
    echo "Skipping $label packages."
  fi
}

# --- Phase 2: Install packages ---
echo -e "\n${YELLOW}--- Phase 2: Packages ---${NC}"
if [ -f "$REPO_DIR/pkglist-base.txt" ]; then
  install_pkglist "$REPO_DIR/pkglist-base.txt" "base"
fi

if [ "$PROFILE" = "all" ]; then
  if [ -f "$REPO_DIR/pkglist-rice.txt" ]; then
    install_pkglist "$REPO_DIR/pkglist-rice.txt" "rice"
  fi
  if [ -f "$REPO_DIR/pkglist-dev.txt" ]; then
    install_pkglist "$REPO_DIR/pkglist-dev.txt" "dev"
  fi
fi

# --- Phase 3: Deploy base/ (always) ---
echo -e "\n${YELLOW}--- Phase 3: Deploy base ---${NC}"
for dir in "$REPO_DIR/base/"*/; do
  name="$(basename "$dir")"
  echo -n "base/$name → ~/.config/$name ... "
  if $DRY_RUN; then
    echo -e "${YELLOW}[DRY]${NC}"
  else
    mkdir -p "$HOME/.config/$name"
    if cp -r "$dir/." "$HOME/.config/$name/" 2> /dev/null; then
      echo -e "${GREEN}OK${NC}"
    else
      echo -e "${RED}FAIL${NC}"
    fi
  fi
done

if [ -f "$REPO_DIR/base/starship.toml" ]; then
  if $DRY_RUN; then
    echo -e "${YELLOW}[DRY] base/starship.toml → ~/.config/${NC}"
  else
    cp "$REPO_DIR/base/starship.toml" "$HOME/.config/"
    echo "Copied starship.toml"
  fi
fi

# --- Phase 4: Deploy rice/ (all only) ---
if [ "$PROFILE" = "all" ] && [ -d "$REPO_DIR/rice" ]; then
  echo -e "\n${YELLOW}--- Phase 4: Deploy rice ---${NC}"
  for dir in "$REPO_DIR/rice/"*/; do
    name="$(basename "$dir")"
    echo -n "rice/$name → ~/.config/$name ... "
    if $DRY_RUN; then
      echo -e "${YELLOW}[DRY]${NC}"
    else
      mkdir -p "$HOME/.config/$name"
      if cp -r "$dir/." "$HOME/.config/$name/" 2> /dev/null; then
        echo -e "${GREEN}OK${NC}"
      else
        echo -e "${RED}FAIL${NC}"
      fi
    fi
  done
fi

# --- Phase 5: Deploy dev/ (all only) ---
if [ "$PROFILE" = "all" ] && [ -d "$REPO_DIR/dev" ]; then
  echo -e "\n${YELLOW}--- Phase 5: Deploy dev ---${NC}"
  for dir in "$REPO_DIR/dev/"*/; do
    name="$(basename "$dir")"
    echo -n "dev/$name → ~/.config/$name ... "
    if $DRY_RUN; then
      echo -e "${YELLOW}[DRY]${NC}"
    else
      mkdir -p "$HOME/.config/$name"
      if cp -r "$dir/." "$HOME/.config/$name/" 2> /dev/null; then
        echo -e "${GREEN}OK${NC}"
      else
        echo -e "${RED}FAIL${NC}"
      fi
    fi
  done
fi

# --- Phase 6: Deploy Wallpapers ---
echo -e "\n${YELLOW}--- Phase 6: Wallpapers ---${NC}"
if [ -d "$REPO_DIR/Wallpapers" ]; then
  echo -n "Wallpapers → ~/Pictures/Wallpapers ... "
  if $DRY_RUN; then
    echo -e "${YELLOW}[DRY]${NC}"
  else
    mkdir -p "$HOME/Pictures/Wallpapers"
    if cp -r "$REPO_DIR/Wallpapers/." "$HOME/Pictures/Wallpapers/" 2> /dev/null; then
      echo -e "${GREEN}OK${NC}"
    else
      echo -e "${RED}FAIL${NC}"
    fi
  fi
fi

# --- Phase 7: Setup scripts ---
echo -e "\n${YELLOW}--- Phase 7: Configuration ---${NC}"
if [ -d "$REPO_DIR/setup" ]; then
  chmod +x "$REPO_DIR/scripts/"*.sh
  for script in "$REPO_DIR/setup"/*.sh; do
    name="$(basename "$script")"
    echo -e "\n${MAGENTA}Running: $name${NC}"
    run bash "$script"
  done
fi

# --- Phase 8: Fix permissions ---
echo -e "\n${YELLOW}--- Phase 8: Permissions ---${NC}"
if ! $DRY_RUN; then
  find "$HOME/.config/" -name "*.sh" -exec chmod +x {} \; 2> /dev/null
  echo -e "${GREEN}OK${NC}"
fi

echo -e "${MAGENTA}"
echo "=========================================="
$DRY_RUN && echo "      DRY RUN COMPLETE (no changes made)"
! $DRY_RUN && echo "      INSTALLATION COMPLETE!"
echo "      Profile: $PROFILE"
echo "=========================================="
echo -e "${NC}"
