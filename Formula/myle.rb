# Written by the release workflow of github.com/myleapp/api (packaging/homebrew/myle.rb.in): do not edit here.
class Myle < Formula
  desc "Command-line tool for the Myle API"
  homepage "https://developers.myleapp.fr/en/guides/cli"
  license "Apache-2.0"

  on_macos do # one universal binary for both
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.1.0/myle-0.1.0-universal-apple-darwin.tar.gz"
      sha256 "54ad13e282861d65358ee677c55628272f490ad90338aba82643d95111c75ddb"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.1.0/myle-0.1.0-universal-apple-darwin.tar.gz"
      sha256 "54ad13e282861d65358ee677c55628272f490ad90338aba82643d95111c75ddb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.1.0/myle-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8074dd4a407709727a31e9b9ffe713dcf19ef2e34f9c3d5ae4eeaff5bebed1f5"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.1.0/myle-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c912314e557dfad7ed9e20efd08e8e4b533d53ac333ded0532b096d8c0f790be"
    end
  end

  def install
    bin.install "myle"
    bash_completion.install "completions/myle.bash" => "myle"
    zsh_completion.install "completions/_myle"
    fish_completion.install "completions/myle.fish"
    man1.install "man/myle.1" if File.exist?("man/myle.1")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/myle --version")
    assert_match "myle", shell_output("#{bin}/myle completion --shell bash")
  end
end
