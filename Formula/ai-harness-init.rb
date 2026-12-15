# ai-harness-init.rb — Homebrew-Formel-Skeleton (slice-tap-verteilt-die-release-assets,
# LH-QA-04). Formularseitig: dieselbe Kopplung wie SHA256SUMS nach ADR-0059 — das
# Formular reist als Release-Asset;
# der Bau injiziert genau einen Wert ins Binary, die Fassung (ADR-0063 Festlegung 1);
# eingebettete Vorgaben aus dem Quellstand berührt das nicht.
# Die sechs markierten Platzhalter-Felder unten werden im Release-Workflow je Schnitt aus der SHA256SUMS
# desselben Schnitts befuellt (.github/workflows/release.yml, Job `artifacts`) und
# ersetzen keinen Wert im Binary — dieses Skeleton bleibt dabei unveraendert. Vier
# Plattformen, nicht sechs: Homebrew traegt Windows nicht.
class AiHarnessInit < Formula
  desc "Bootstrap-Werkzeug fuer den AI-Harness-Prozess"
  homepage "https://github.com/pt9912/ai-harness-init"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.13.0/ai-harness-init-darwin-arm64"
      sha256 "2eac993d6a6d1d0cdee5fa9569be8688c982e2f71acf20206d171fa09b9257ff"
    end
    on_intel do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.13.0/ai-harness-init-darwin-amd64"
      sha256 "a82b30540e350cfed0f22fb125c06fba779aba784bc99183e8cc5ac32e118d4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.13.0/ai-harness-init-linux-arm64"
      sha256 "01393b9a7c063cf97baf80e668568c84a9132ba8aa73a28c4eb538a9e7d4d3d2"
    end
    on_intel do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.13.0/ai-harness-init-linux-amd64"
      sha256 "466516017a2c89602090ad9a4d0142ae188b9e5532e9c07848efb2ef650b95d1"
    end
  end

  def install
    bin.install Dir["ai-harness-init-*"].first => "ai-harness-init"
  end

  test do
    system "#{bin}/ai-harness-init", "--help"
  end
end
