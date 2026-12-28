class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.55.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-accelerated-v0.55.0-darwin-arm64.tar.gz"
      sha256 "0bf89ec8344dcee118f9a0b0977c9b0274ed0f6a5c7c47d9c383bc9d0d7a85cd"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-accelerated-v0.55.0-darwin-amd64.tar.gz"
      sha256 "7903d7f1e24c69a8cc0f7c63689fe06134139fe4fcc31b7000256607f3971d8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-accelerated-v0.55.0-linux-arm64.tar.gz"
      sha256 "3cfb4450b1fcdd3bd0a9db45c4aacccd0a3f457caa4d962f2ac4de4847f196e6"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.55.0/nutria-accelerated-v0.55.0-linux-amd64.tar.gz"
      sha256 "ea23a15489afd1164d8646dc4921864d50b51e289d03256a379d11c803c0a656"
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
