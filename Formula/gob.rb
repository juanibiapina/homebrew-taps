# typed: false
# frozen_string_literal: true

# Written by scripts/homebrew-formula in juanibiapina/gob. DO NOT EDIT.
class Gob < Formula
  desc "Background job management for HUMANs and AGENTs"
  homepage "https://github.com/juanibiapina/gob"
  version "4.0.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_intel do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.0/gob_4.0.0_darwin_amd64.tar.gz"
      sha256 "405dca3581fa807abbd88a53285c6d995349479406b72b04a58e5af92719551c"
    end
    on_arm do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.0/gob_4.0.0_darwin_arm64.tar.gz"
      sha256 "b172389ef1b3e22dafb3dcd2b3b6b23537046841cd38805413588e1e2126b053"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.0/gob_4.0.0_linux_amd64.tar.gz"
      sha256 "98b27d18ad28c8fb7922c0c6bd2ccb1ef87b8e2dd6877c03d370036959190fad"
    end
    on_arm do
      url "https://github.com/juanibiapina/gob/releases/download/v4.0.0/gob_4.0.0_linux_arm64.tar.gz"
      sha256 "2deb253f8013a7623a4138a06f1c6463793e48ef7e582acbf45dfac0c48de546"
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
