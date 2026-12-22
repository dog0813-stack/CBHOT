#!/usr/bin/env bash
# CBHOT Agent Skill installer (modeled after upstream AIHOT).
# Downloads and SHA-256 validates the complete runtime package before one directory swap.

set -euo pipefail

SITE="https://radar.gxcgroup.cn"
SKILL_NAME="cbhot"
INSTALL_DIR="${HOME}/.agents/skills/${SKILL_NAME}"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dir)
      INSTALL_DIR="$2"
      shift 2
      ;;
    --site)
      SITE="${2%/}"
      shift 2
      ;;
    -h|--help)
      echo "Usage: install.sh [--dir <install_dir>] [--site <site_url>]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 2
      ;;
  esac
done

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

mkdir -p "${TMP_DIR}/pkg/agents"
curl -fsSL --compressed "${SITE}/cbhot-skill/manifest.sha256" -o "${TMP_DIR}/manifest.sha256"
curl -fsSL --compressed "${SITE}/cbhot-skill/SKILL.md" -o "${TMP_DIR}/pkg/SKILL.md"
curl -fsSL --compressed "${SITE}/cbhot-skill/LICENSE" -o "${TMP_DIR}/pkg/LICENSE"
curl -fsSL --compressed "${SITE}/cbhot-skill/agents/openai.yaml" -o "${TMP_DIR}/pkg/agents/openai.yaml"

if command -v sha256sum >/dev/null 2>&1; then
  (cd "${TMP_DIR}/pkg" && sha256sum -c "${TMP_DIR}/manifest.sha256")
elif command -v shasum >/dev/null 2>&1; then
  (cd "${TMP_DIR}/pkg" && shasum -a 256 -c "${TMP_DIR}/manifest.sha256")
else
  echo "Warning: sha256sum/shasum not found, skipping checksum verification" >&2
fi

mkdir -p "$(dirname "${INSTALL_DIR}")"
rm -rf "${INSTALL_DIR}.prev"
if [[ -e "${INSTALL_DIR}" ]]; then
  mv "${INSTALL_DIR}" "${INSTALL_DIR}.prev"
fi
mv "${TMP_DIR}/pkg" "${INSTALL_DIR}"
rm -rf "${INSTALL_DIR}.prev"

echo "Installed ${SKILL_NAME} skill to ${INSTALL_DIR}"
echo "Try asking your agent: 今天全球精酿啤酒有什么新动态？"
