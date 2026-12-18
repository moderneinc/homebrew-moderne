class Mod < Formula
  desc "Automated code remediation."
  homepage "https://moderne.io"
  license :public_domain
  url "https://artifacts.codegenomeproject.org/maven/io/moderne/moderne-cli/4.15.2/moderne-cli-4.15.2-modw.sh"
  sha256 "ccbd8d36bdd5524a8b681ba3b214ac429d2054a1523172941db7bfda67a7626b"
  version "4.15.2"

  def install
    bin.install "moderne-cli-#{version}-modw.sh" => "modw"
    bin.install_symlink bin/"modw" => "mod"
  end

  test do
    system "#{bin}/mod", "--version"
  end
end
