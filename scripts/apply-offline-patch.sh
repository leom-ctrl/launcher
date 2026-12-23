#!/usr/bin/env bash
set -euo pipefail

TARGET="launcher/ui/pages/global/AccountListPage.cpp"
python3 - << 'PY'
from pathlib import Path

p = Path("launcher/ui/pages/global/AccountListPage.cpp")
src = p.read_text()

old = """    if (!m_accounts->anyAccountIsValid()) {
        QMessageBox::warning(this, tr("Error"),
                             tr("You must add a Microsoft account that owns Minecraft before you can add an offline account."
                                "<br><br>"
                                "If you have lost your account you can contact Microsoft for support."));
        return;
    }

"""

if old in src:
    p.write_text(src.replace(old, "", 1))
    print("Patch offline appliqué.")
else:
    print("Patch déjà absent ou format différent.")
PY
