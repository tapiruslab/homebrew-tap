class Cipanion < Formula
  desc "Zero-dependency local Rust LLM inference engine with 3-tier VRAM/RAM/NVMe streaming and Hybrid RAG"
  homepage "https://tapirusdb.com/cipanion"
  version "0.3.17"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://tapirusdb.com/downloads/cipanion/v0.3.17/cipanion-aarch64-apple-darwin.tar.gz"
      sha256 "3ea0ce1e530707168932d7b06ab340a363ef3171901065a4d489efae44a36b7f"
    end
    on_intel do
      url "https://tapirusdb.com/downloads/cipanion/v0.3.17/cipanion-x86_64-apple-darwin.tar.gz"
      sha256 "7d4631924ffbf48d8456b775c29c9a6c9cab89c522bacec3ba3d56a7dcfc4667"
    end
  end

  on_linux do
    on_arm do
      url "https://tapirusdb.com/downloads/cipanion/v0.3.17/cipanion-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f23ef92ccdd8e10d71ee820089213117de2b2c079eaa9c115ff7343d4f0dc1f9"
    end
    on_intel do
      url "https://tapirusdb.com/downloads/cipanion/v0.3.17/cipanion-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19b31f71c7d0b8422f28705d116188efb0004295d90ea893021a4f4b32927239"
    end
  end

  def install
    bin.install "cipanion"
  end

  service do
    run [opt_bin/"cipanion", "serve", "--port", "11434"]
    keep_alive true
    working_dir var/"cipanion"
    log_path var/"log/cipanion.log"
    error_log_path var/"log/cipanion.log"
  end

  test do
    assert_match "cipanion", shell_output("#{bin}/cipanion --help")
  end
end
