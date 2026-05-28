#!/usr/bin/env bash
set -euo pipefail

workspace="${CHAMP_WORKSPACE:-$(pwd)/champ_ws}"
src_dir="${workspace}/src"
champ_ref="${CHAMP_REF:-master}"
champ_teleop_ref="${CHAMP_TELEOP_REF:-master}"

mkdir -p "${src_dir}"

if [ ! -d "${src_dir}/champ/.git" ]; then
  git clone --recursive https://github.com/chvmp/champ.git "${src_dir}/champ"
else
  git -C "${src_dir}/champ" submodule update --init --recursive
fi

git -C "${src_dir}/champ" fetch --all --tags
git -C "${src_dir}/champ" checkout "${champ_ref}"
git -C "${src_dir}/champ" submodule update --init --recursive

if [ ! -d "${src_dir}/champ_teleop/.git" ]; then
  git clone https://github.com/chvmp/champ_teleop.git "${src_dir}/champ_teleop"
fi

git -C "${src_dir}/champ_teleop" fetch --all --tags
git -C "${src_dir}/champ_teleop" checkout "${champ_teleop_ref}"

echo "CHAMP workspace is ready: ${workspace}"
