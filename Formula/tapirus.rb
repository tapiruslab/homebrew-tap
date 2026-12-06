class Tapirus < Formula
  desc "Embedded AI-native Rust database with SQL, vector search, GraphRAG, and ChaCha20 encryption"
  homepage "https://tapirusdb.com"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tapiruslab/TapirusDB/releases/download/v1.3.0/tapirus-macos-aarch64.tar.gz"
      sha256 "37d73137ca0dda49e899a908b371dfa7306cb1790b9bf88773c9fa5e9b1d1ad6"
    end
    on_intel do
      url "https://github.com/tapiruslab/TapirusDB/releases/download/v1.3.0/tapirus-macos-x86_64.tar.gz"
      sha256 "1ab12bf4a3ce8b135de5b6338d9cfb63167ac3f700dcbb36766e8439c017b7ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tapiruslab/TapirusDB/releases/download/v1.3.0/tapirus-linux-aarch64.tar.gz"
      sha256 "0754bb166c321d66c5ea80c5d5c0be4ad8415b4841d89baf0f1a0a51442e4c2a"
    end
    on_intel do
      url "https://github.com/tapiruslab/TapirusDB/releases/download/v1.3.0/tapirus-linux-x86_64.tar.gz"
      sha256 "27435235bd59f2ba5f77203f60af3ced6a252f10d764e2f80ae370fe6b05bd03"
    end
  end

  def install
    bin.install "tapirus"
    lib.install Dir["libtapirus.*"] if Dir["libtapirus.*"].any?
    include.install "include/tapirus.h" if File.exist?("include/tapirus.h")
  end

  test do
    assert_match "tapirus", shell_output("#{bin}/tapirus --help")
  end
end
