class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.54.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-accelerated-v0.54.0-darwin-arm64.tar.gz"
      sha256 "0791dccebb61309b0213b482a8064312644dda70196c2a91c2a3713b2b747291"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-accelerated-v0.54.0-darwin-amd64.tar.gz"
      sha256 "a8a09c4efb51371e8fba14a7265dc4853eaf07bfa17cf3fe5535b7e608be3565"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-accelerated-v0.54.0-linux-arm64.tar.gz"
      sha256 "becb6c4438dd52886833ed472df4a17ee3770cc14fcca15bcf83ca6938f53c9e"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.54.0/nutria-accelerated-v0.54.0-linux-amd64.tar.gz"
      sha256 "83bb2155905143a7cb44ac2cdb799adb8d99b50cd09247afad1641b2f27461a6"
    end
  end

  def install
    bin.install "nutria-accelerated"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria-accelerated --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria-accelerated --experimental-vm hello.nutria")
  end
end
