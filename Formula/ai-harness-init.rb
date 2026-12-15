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
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.12.0/ai-harness-init-darwin-arm64"
      sha256 "f7bc455dcfba414f54a76f9e4ac41f1d2d47909c58751b189eb95f5762481f3f"
    end
    on_intel do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.12.0/ai-harness-init-darwin-amd64"
      sha256 "7c785be4814a85641f949060f4046b752e8c87136c92b7b2c43bf4cda239b169"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.12.0/ai-harness-init-linux-arm64"
      sha256 "652c60922803cb5ed5c5f5937448a6c79f80fd06caeb4831206e82305bcf5679"
    end
    on_intel do
      url "https://github.com/pt9912/ai-harness-init/releases/download/v0.12.0/ai-harness-init-linux-amd64"
      sha256 "bec46645c6649f689bbe13776a8ff5b78458ff2768b4a9e779bfaa6203f1abd0"
    end
  end

  def install
    bin.install Dir["ai-harness-init-*"].first => "ai-harness-init"
  end

  test do
    system "#{bin}/ai-harness-init", "--help"
  end
end
