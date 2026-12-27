class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.53.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-accelerated-v0.53.0-darwin-arm64.tar.gz"
      sha256 "54f01ae6153b71a54f9fda9e166cae30b026cde3f39b0a2a0ffb04f4fb9b4cec"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-accelerated-v0.53.0-darwin-amd64.tar.gz"
      sha256 "64c75e8a96a39ea5022887ee9526a51cf7c5442ab242a73f32c833aec34c2f7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-accelerated-v0.53.0-linux-arm64.tar.gz"
      sha256 "2ef3cd7e567567638b4d7ac3a051ebb706e553f9d2d2b464a2e736c5578decad"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.53.0/nutria-accelerated-v0.53.0-linux-amd64.tar.gz"
      sha256 "92524fb77c90cc46cf047d6f236f05136ef59fa1bd7c2a62fe184a7d9b169a66"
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
