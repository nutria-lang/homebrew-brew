class Nutria < Formula
  desc "Programming language for predictable scripts and CLI tools"
  homepage "https://nutrialang.org/"
  version "0.56.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-v0.56.0-darwin-arm64.tar.gz"
      sha256 "afa8a9051c1b5fc2691c8ccc5d0297bf09b0db4c71de63a04eb9ed179e045975"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-v0.56.0-darwin-amd64.tar.gz"
      sha256 "c042815f175b152c6a96731a7ed05aae9db435e2651a1c0fe2e96f33c35baef0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-v0.56.0-linux-arm64.tar.gz"
      sha256 "646e44abc83dc7c814524ffb8d656a53914c56fe3035410531e737382a689a59"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.56.0/nutria-v0.56.0-linux-amd64.tar.gz"
      sha256 "9035cbce6ffcbc4fa0255fb80ee7a460f66f315db19dab779158c393a54ec90a"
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
