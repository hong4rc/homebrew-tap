# Prebuilt binaries rather than build-from-source: starchip publishes an archive for every target
# this formula supports, and a from-source build would pull the whole Rust toolchain onto a
# machine that only wants a prompt.
class Starchip < Formula
  desc "Fast, async, easy-to-theme prompt for zsh"
  homepage "https://github.com/hong4rc/starchip"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.0/starchip-macos-apple-silicon.tar.gz"
      sha256 "cc1f205d335295a8a03ebaae2b4bb9a707f6c2dbdb831548620f71a6d23b7717"
    end
    on_intel do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.0/starchip-macos-intel.tar.gz"
      sha256 "7a1439c479ef8f194194adea4832f856f5ec5507728251ba0a5aa14f8ca0cb6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.0/starchip-linux-arm64.tar.gz"
      sha256 "76a8cabeee45aca0c6dbe81d73b980d94b17abf7320218d9155f8e3c7469d150"
    end
    on_intel do
      url "https://github.com/hong4rc/starchip/releases/download/v0.1.0/starchip-linux-amd64.tar.gz"
      sha256 "d2ed6ca9ee5abd3aa1f9dfd1a8e469a652326c970c6f850239475ffd819f7f09"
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
