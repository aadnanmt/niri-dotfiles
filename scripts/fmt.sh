#!/usr/bin/env bash
# Format all source files in-place

# shellcheck source=scripts/colors.sh
source "$(dirname "$0")/colors.sh"

echo -e "${MAGENTA}==========================================${NC}"
echo -e "${MAGENTA}   FORMAT${NC}"
echo -e "${MAGENTA}==========================================${NC}"

# shfmt: format shell scripts
if command -v shfmt >/dev/null; then
  echo -e "\n${YELLOW}--- shfmt -w ---${NC}"
  shfmt -w base/ scripts/
  echo -e "${GREEN}[OK] shfmt${NC}"
else
  echo -e "\n${YELLOW}[SKIP] shfmt not installed${NC}"
fi

# fish_indent: format fish scripts
if command -v fish_indent >/dev/null; then
  echo -e "\n${YELLOW}--- fish_indent -w ---${NC}"
  find base/ -name "*.fish" -exec fish_indent -w {} +
  echo -e "${GREEN}[OK] fish_indent${NC}"
else
  echo -e "\n${YELLOW}[SKIP] fish_indent not installed${NC}"
fi

echo -e "${MAGENTA}==========================================${NC}"
echo -e "${GREEN}All formatting done!${NC}"
echo -e "${MAGENTA}==========================================${NC}"
