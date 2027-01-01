class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.60.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-accelerated-v0.60.0-darwin-arm64.tar.gz"
      sha256 "ef4d752cffdc603e88e4776a940b990bf0089e768f3fb128046c3388e1989429"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-accelerated-v0.60.0-darwin-amd64.tar.gz"
      sha256 "7a7f47ba24e3c677305dfc2f0fea0aa8c11876e96a632877b9125251112fee11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-accelerated-v0.60.0-linux-arm64.tar.gz"
      sha256 "db6fa00adbffdd1e328ddf1530d06df71b846a999f130d68d9969ab17b5ca792"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-accelerated-v0.60.0-linux-amd64.tar.gz"
      sha256 "4021ba82718ba5cb65013d0d77376e538e4499fae2dc8f079e05f339a3cb8034"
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
