# typed: false
# frozen_string_literal: true

# Homebrew formula for loam.dev.
#
# RENDERED by tool/release-local.sh in silvio-l/loam
# (run locally at release time) and pushed into silvio-l/homebrew-loam.
# Do not edit the copy in the tap by hand — edit this template instead.
# The version and per-arch checksums are filled in at release time.
class Loam < Formula
  desc "Codebase intelligence & anti-AI-slop for Dart & Flutter"
  homepage "https://getloam.dev"
  version "0.1.18"
  license "MIT"

  # Apple Silicon only — Intel Macs install via `dart pub global activate loam`.
  on_macos do
    on_arm do
      url "https://github.com/silvio-l/loam/releases/download/v0.1.18/loam-macos-arm64.tar.gz"
      sha256 "5ee993142800ba2172d08a126963a3b0764a774b6759db682b30dd0612b6abb5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/silvio-l/loam/releases/download/v0.1.18/loam-linux-x86_64.tar.gz"
      sha256 "d22f1df84826d36708b19051a62f18cd7e0f11e11e6d56c4f8f211c09616e9a2"
    end
  end

  def install
    bin.install "loam"
  end

  test do
    # Assert the *version*, not just the name: a stale or mis-rendered formula
    # whose binary reports a different baked-in version than the formula claims
    # must fail `brew test`. `loam --version` prints `loam <version>` on line 1.
    assert_match "loam #{version}", shell_output("#{bin}/loam --version")
  end

  livecheck do
    url :stable
    strategy :github_latest
  end
end
