# Written by the release workflow of github.com/myleapp/api (packaging/homebrew/myle.rb.in): do not edit here.
class Myle < Formula
  desc "Command-line tool for the Myle API"
  homepage "https://developers.myleapp.fr/en/guides/cli"
  license "Apache-2.0"

  on_macos do # one universal binary for both
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.2.0/myle-0.2.0-universal-apple-darwin.tar.gz"
      sha256 "bed0f7cb6daab720d8ef3de424ba0356908aecc64c87dda5f0cc0cd445b30ac5"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.2.0/myle-0.2.0-universal-apple-darwin.tar.gz"
      sha256 "bed0f7cb6daab720d8ef3de424ba0356908aecc64c87dda5f0cc0cd445b30ac5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.2.0/myle-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "097e398962f83c08a0af39e2f6859ee882ad70a50833605ce7c4acb5d3e52030"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.2.0/myle-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3738e5a099c333447438f086269122db6ce09dbd91772357bbda06b8414f331d"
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
