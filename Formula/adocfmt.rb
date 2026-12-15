class Adocfmt < Formula
  desc "An opinionated AsciiDoc formatter"
  homepage "https://github.com/dheid/adocfmt"
  url "https://github.com/dheid/adocfmt/releases/download/v0.4.0/adocfmt.jar"
  version "0.4.0"
  sha256 "9f27f6d2476667517abfced9a50b9c2e3e8fa6d77b324f59ac9e3360d92a83eb"
  license "Apache-2.0"

  depends_on "openjdk@17"

  resource "man" do
    url "https://github.com/dheid/adocfmt/releases/download/v0.4.0/adocfmt.1"
    sha256 "f83127634c1f9a958c932e84ac3db2e2d10094481570df46c82d705dff874dcf"
  end

  def install
    libexec.install "adocfmt.jar"
    bin.write_jar_script libexec/"adocfmt.jar", "adocfmt", java_version: "17"
    resource("man").stage { man1.install "adocfmt.1" }
  end

  test do
    system "#{bin}/adocfmt", "--help"
    assert_path_exists man1/"adocfmt.1"
  end
end
