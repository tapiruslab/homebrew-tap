class Tapisaurus < Formula
  desc "Unified multi-model Rust database server with 6 native wire protocols and SQL:2011 Bitemporal GraphRAG"
  homepage "https://tapirusdb.com/tapisaurus"
  version "0.5.1"
  license "BSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/tapiruslab/TapisaurusDB/releases/download/v0.5.1/tapisaurus-macos-arm64.tar.gz"
      sha256 "c43bd35c42df1ee30cc73aee7e8eb2747a72ec66d43f20dc5e43e2109da57afe"
    end
    on_intel do
      url "https://github.com/tapiruslab/TapisaurusDB/releases/download/v0.5.1/tapisaurus-macos-x86_64.tar.gz"
      sha256 "c494ca60a27bd8c5ffc769610bd4dfd5b36abcd0a4197a77a1602ceebd551b14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tapiruslab/TapisaurusDB/releases/download/v0.5.1/tapisaurus-linux-arm64-robot-chip.tar.gz"
      sha256 "a7744d95449a30f517cf56b0b5d63b3148d39980b6be4e900a6029bee54c7f8f"
    end
    on_intel do
      url "https://github.com/tapiruslab/TapisaurusDB/releases/download/v0.5.1/tapisaurus-linux-x86_64.tar.gz"
      sha256 "fb9fc91055b4e844cb376e91af5624c2303145f037ae1cdbc9858c004130d967"
    end
  end

  def install
    bin.install "tapisaurus"
  end

  service do
    run [opt_bin/"tapisaurus", "serve"]
    keep_alive true
    working_dir var/"tapisaurus"
    log_path var/"log/tapisaurus.log"
    error_log_path var/"log/tapisaurus.log"
  end

  test do
    assert_match "tapisaurus", shell_output("#{bin}/tapisaurus --help")
  end
end
