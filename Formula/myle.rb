# Written by the release workflow of github.com/myleapp/api (packaging/homebrew/myle.rb.in): do not edit here.
class Myle < Formula
  desc "Command-line tool for the Myle API"
  homepage "https://developers.myleapp.fr/en/guides/cli"
  license "Apache-2.0"

  on_macos do # one universal binary for both
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.4.0/myle-0.4.0-universal-apple-darwin.tar.gz"
      sha256 "edee42f6996bbce3855fe365cec88b28ef673510ae1c07dff5256af648a8c81e"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.4.0/myle-0.4.0-universal-apple-darwin.tar.gz"
      sha256 "edee42f6996bbce3855fe365cec88b28ef673510ae1c07dff5256af648a8c81e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.4.0/myle-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a34fb6d3541568494b2e768f4b4e03a28066d4b759033e6cc076058e87e69718"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.4.0/myle-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1bf6e93b85a477203987dca122a54bf26f022a98272c840526cae654a68a361d"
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
