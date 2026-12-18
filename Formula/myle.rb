# Written by the release workflow of github.com/myleapp/api (packaging/homebrew/myle.rb.in): do not edit here.
class Myle < Formula
  desc "Command-line tool for the Myle API"
  homepage "https://developers.myleapp.fr/en/guides/cli"
  license "Apache-2.0"

  on_macos do # one universal binary for both
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.3.0/myle-0.3.0-universal-apple-darwin.tar.gz"
      sha256 "e9897ff3084781b64e207b4201be255c3c77111e27e4291a7b73386c34c234a7"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.3.0/myle-0.3.0-universal-apple-darwin.tar.gz"
      sha256 "e9897ff3084781b64e207b4201be255c3c77111e27e4291a7b73386c34c234a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/myleapp/api/releases/download/v0.3.0/myle-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb011cad7e65867ed8b1b76ad0880bd2ff24c85e49b13050c12f395b5e16e2d9"
    end
    on_arm do
      url "https://github.com/myleapp/api/releases/download/v0.3.0/myle-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "186833f587bbec0404b32b51d5776d7dc6f1085d573a323f03d4ee94df151dac"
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
