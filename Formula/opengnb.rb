class Opengnb < Formula
  desc "Decentralized P2P software-defined virtual network with NAT traversal"
  homepage "https://github.com/opengnb/opengnb"
  url "https://github.com/opengnb/opengnb/archive/b6eaa21854c9c930fc4ea6bd9c9a76a8832215b6.tar.gz"
  version "1.6.9"
  sha256 "323053dcffb994dd7de581edf69b7af8bfecdacaab612917ba042a1b863b1b89"
  license "GPL-3.0-or-later"
  head "https://github.com/opengnb/opengnb.git", branch: "master"

  def install
    makefile = OS.mac? ? "Makefile.Darwin" : "Makefile.linux"
    system "make", "-f", makefile, "CC=#{ENV.cc}", "install"
    bin.install "bin/gnb", "bin/gnb_ctl", "bin/gnb_crypto", "bin/gnb_es"
    doc.install "LICENSE", "README.md", "README_CN.md"
  end

  def caveats
    <<~EOS
      OpenGNB creates a system utun interface and requires root privileges when running `gnb`:
        sudo #{opt_bin}/gnb --help

      Binaries installed:
        - gnb
        - gnb_ctl
        - gnb_crypto
        - gnb_es
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gnb --version")
    assert_predicate bin/"gnb_ctl", :executable?
    assert_predicate bin/"gnb_crypto", :executable?
    assert_predicate bin/"gnb_es", :executable?
  end
end
