class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.60.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-v0.60.0-darwin-arm64.tar.gz"
      sha256 "d6dae005372fbb807f77ca39ea76cabb8c5e595ec2d423fe21346b2247793112"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-v0.60.0-darwin-amd64.tar.gz"
      sha256 "91f2aa0e637b55b43fb89ee4375ebd0585785b8f11c2fcde3052a098567c5cdc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-v0.60.0-linux-arm64.tar.gz"
      sha256 "5530f4d894f543c741323fcdb2c84a069adc02348ad32361832cd6fbf2737536"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.60.0/nutria-v0.60.0-linux-amd64.tar.gz"
      sha256 "1f66ff0051ced313e360f83bddfb1fc72ecc2b36b9d1125921477276fd70e5c5"
    end
  end

  def install
    bin.install "nutria"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_equal "nutria v#{version}\n", shell_output("#{bin}/nutria --version")
    (testpath/"hello.nutria").write <<~NUTRIA
      pkg main

      fun Main() { Println("Hello, Nutria!") }
    NUTRIA
    assert_equal "Hello, Nutria!\n", shell_output("#{bin}/nutria hello.nutria")
  end
end
