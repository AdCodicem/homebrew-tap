# Written by the update workflow (.github/workflows/update.yml) from AdCodicem.Pdf's release of adpdf
# 0.2.0-preview.1172: every file it names was checked against the build provenance attestation of that release.
# A change made here by hand is overwritten by the next release.
class Adpdf < Formula
  desc "Read, validate, repair, merge and split PDF documents"
  homepage "https://adcodicem.github.io/AdCodicem.Pdf/"
  version "0.2.0-preview.1172"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1172/adpdf-0.2.0-preview.1172-osx-arm64"
    sha256 "dab68ed888e906e974fdb03b32af4e2f3020c7a4b252a059c53b0427fc92f194"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1172/adpdf-0.2.0-preview.1172-linux-x64"
    sha256 "f6c134217f6da69a8806d90b01bff94bece53bbe02871e141310046211aec5a8"
  end

  resource "NOTICE" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1172/NOTICE"
    sha256 "218ec01b132fc3d5b07fadcc918857e68b34574856dec6f0559b6bee50d1911a"
  end
  resource "LICENSE-arlington-pdf-model" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1172/LICENSE-arlington-pdf-model"
    sha256 "c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4"
  end
  resource "LICENSE-dotnet.txt" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1172/LICENSE-dotnet.txt"
    sha256 "cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310"
  end
  resource "THIRD-PARTY-NOTICES-dotnet.txt" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1172/THIRD-PARTY-NOTICES-dotnet.txt"
    sha256 "63602f4e12a4521c80c921faf58bd2abaabb376a5895dfe87857d4547c1c1179"
  end

  def install
    bin.install (OS.mac? ? "adpdf-#{version}-osx-arm64" : "adpdf-#{version}-linux-x64") => "adpdf"
    resources.each { |notice| notice.stage { prefix.install notice.name } }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adpdf --version")
  end
end
