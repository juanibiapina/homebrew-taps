# typed: false
# frozen_string_literal: true

# Written by scripts/homebrew-formula in juanibiapina/gob. DO NOT EDIT.
class Gob < Formula
  desc "Background job management for HUMANs and AGENTs"
  homepage "https://github.com/juanibiapina/gob"
  version "4.0.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_intel do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.1/gob_4.0.1_darwin_amd64.tar.gz"
      sha256 "f9292b44aee51674dbb34f2d6615703f825243e417e833c5a3e839ca703fff4b"
    end
    on_arm do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.1/gob_4.0.1_darwin_arm64.tar.gz"
      sha256 "2c02ec1f6f095a364e9fbe3a53be2e7f9dce3144a770b3b4ac5d7fa4a9e718dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.1/gob_4.0.1_linux_amd64.tar.gz"
      sha256 "9d4693bdce3ca751b0961ec94435c9fe62917942abb616d1728c355358b918a9"
    end
    on_arm do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.1/gob_4.0.1_linux_arm64.tar.gz"
      sha256 "385992c9d420cfc6bfac28c9e05e646049f3950b6786909a8d8809497f62ddcc"
    end
  end

  def install
    bin.install "gob"
    bash_completion.install "completions/gob.bash" => "gob"
    zsh_completion.install "completions/gob.zsh" => "_gob"
    fish_completion.install "completions/gob.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gob --version")
  end
end
