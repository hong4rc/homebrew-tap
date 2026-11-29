# Prebuilt binaries rather than build-from-source: starchip publishes an archive for every target
# this formula supports, and a from-source build would pull the whole Rust toolchain onto a
# machine that only wants a prompt.
class Starchip < Formula
  desc "Fast, async, easy-to-theme prompt for zsh"
  homepage "https://github.com/hong4rc/starchip"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.1/starchip-macos-apple-silicon.tar.gz"
      sha256 "c483a6d9bd2aa9d3228cbe95a8e52c8bf5f54bf493cca724303abc1d97bc6d5f"
    end
    on_intel do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.1/starchip-macos-intel.tar.gz"
      sha256 "cf2c8465bbc43654346d1d559c4036e1942f1df04c95f2a0b877e4be8eaf9f7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.1/starchip-linux-arm64.tar.gz"
      sha256 "723d9c2088b04e069aa303b5e16fbd349f68759f18ee6855be8e98b8f268d209"
    end
    on_intel do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.1/starchip-linux-amd64.tar.gz"
      sha256 "8d21403f971fcc88c3a479f47370f71a8f306f67d2fb1800160a2464e206ff2f"
    end
  end

  def install
    bin.install "starchip"
  end

  def caveats
    <<~EOS
      Add this line at the end of ~/.zshrc:
        eval "$(starchip init zsh)"
      For the instant prompt, add this line at the top of ~/.zshrc:
        [[ -r ${XDG_CACHE_HOME:-$HOME/.cache}/starchip/instant.zsh ]] && source ${XDG_CACHE_HOME:-$HOME/.cache}/starchip/instant.zsh
      Pick a theme: starchip themes
    EOS
  end

  test do
    assert_match "starchip #{version}", shell_output("#{bin}/starchip --version")
    assert_match "__starchip_precmd", shell_output("#{bin}/starchip init zsh")
    system bin/"starchip", "prompt", "--full"
  end
end
