class NutriaAccelerated < Formula
  desc "Experimental accelerated native edition of Nutria"
  homepage "https://nutrialang.org/"
  version "0.52.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-accelerated-v0.52.0-darwin-arm64.tar.gz"
      sha256 "1b75ca1e924e4c63c094427808733cf4d5774ecf31c116acf510adef20b4b50e"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-accelerated-v0.52.0-darwin-amd64.tar.gz"
      sha256 "0ecaa43c58894d28ac104c9da73dbf64b085c648273f88e6f558417ae629dc68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-accelerated-v0.52.0-linux-arm64.tar.gz"
      sha256 "58e0734177894499fb57d06231ee0b3d14d442af13a9030c30d8003636cbe168"
    end

    on_intel do
      url "https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/nutria-accelerated-v0.52.0-linux-amd64.tar.gz"
      sha256 "80d5b069bb06228af474d7914e3e1732dbc2a2e5e7cc400124c9600d8a60c5f8"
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
