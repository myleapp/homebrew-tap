# Written by the release workflow of github.com/myleapp/api (packaging/homebrew/myle.rb.in): do not edit here.
class Myle < Formula
  desc "Command-line tool for the Myle API"
  homepage "https://developers.myleapp.fr/en/guides/cli"
  license "Apache-2.0"

  on_macos do # one universal binary for both
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.5.0/myle-0.5.0-universal-apple-darwin.tar.gz"
      sha256 "bdaae0c31e2717611188e9fe1e16f0e66e502c9a409365461e867346c4f51c6f"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.5.0/myle-0.5.0-universal-apple-darwin.tar.gz"
      sha256 "bdaae0c31e2717611188e9fe1e16f0e66e502c9a409365461e867346c4f51c6f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.5.0/myle-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8697adf9f8db065b0d23a10e37d7c264c9d17b97b45ab157e2c048d72487469d"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.5.0/myle-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ebe52d28127d10d8fd1b3edb55e3c5ac51bf8a89424d292963bff8402f738dd8"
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
