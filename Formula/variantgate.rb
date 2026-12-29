class Variantgate < Formula
  desc "Ask for human approval before an AI agent acts"
  homepage "https://variantgate.com/"
  url "https://raw.githubusercontent.com/Clensh/variantgate-agent/v0.33.0/hooks/variantgate.mjs", using: :nounzip
  sha256 "4b73d4a74f7ae403316964023b452965717bc93ec80b4e0e70369a6840f11b3d"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "variantgate.mjs"
    (bin/"variantgate").write <<~SH
      #!/bin/sh
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/variantgate.mjs" "$@"
    SH
  end

  test do
    assert_match "variantgate login", shell_output("#{bin}/variantgate --help")
    ENV.delete("VARIANTGATE_KEY")
    ENV["VARIANTGATE_CONFIG_DIR"] = testpath.to_s
    assert_match "VARIANTGATE_KEY", shell_output("#{bin}/variantgate demo 2>&1", 2)
  end
end
