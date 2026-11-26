# Written by the release workflow of github.com/myleapp/api (packaging/homebrew/myle.rb.in): do not edit here.
class Myle < Formula
  desc "Command-line tool for the Myle API"
  homepage "https://developers.myleapp.fr/en/guides/cli"
  license "Apache-2.0"

  on_macos do # one universal binary for both
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.1.1/myle-0.1.1-universal-apple-darwin.tar.gz"
      sha256 "13a887b5fd44cac06d51c1779af9c0386f77a16b2dabc45369976a37eb43726d"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.1.1/myle-0.1.1-universal-apple-darwin.tar.gz"
      sha256 "13a887b5fd44cac06d51c1779af9c0386f77a16b2dabc45369976a37eb43726d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.1.1/myle-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20532eed6f18a7584d34096856c763c5731418d37eec96e17770cccd6adae0bf"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.1.1/myle-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e394d4a0c45e9413527851b114043a54d83ce2638f5e8eb747ef2aaffc105d75"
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
