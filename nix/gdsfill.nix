# SPDX-License-Identifier: MIT
# Copyright (c) 2026 nix-eda Contributors
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  cmake,
  version ? "0.1.12",
  rev ? null,
  sha256 ? "sha256-Fx5gV/FWHRRT9JwjLFNT/TCsIxlA1hcuH7CXtIuxalg=",
  cargoHash ? "sha256-okJeiIUvXduqep7ldYmLx/mDqZZtxZf4xasQ4vk5MnI=",
}:
rustPlatform.buildRustPackage {
  pname = "gdsfill";
  inherit version;

  src = fetchFromGitHub {
    owner = "aesc-silicon";
    repo = "gdsfill";
    tag = if rev == null then "v${version}" else rev;
    hash = sha256;
  };

  inherit cargoHash;

  nativeBuildInputs = [ cmake ];

  meta = {
    description = "Tool for inserting dummy metal fill into semiconductor layouts";
    homepage = "https://github.com/aesc-silicon/gdsfill";
    license = lib.licenses.agpl3Plus;
    mainProgram = "gdsfill";
    platforms = lib.platforms.all;
  };
}
