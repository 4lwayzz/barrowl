#!/usr/bin/env bash
# Ajusta o projeto Android gerado pelo Capacitor: horizontal, tela cheia, ícone, botão voltar.
set -euo pipefail
cd "$(dirname "$0")/.."
A=android/app/src/main

# 1) tela sempre horizontal
sed -i 's|android:launchMode="singleTask"|android:launchMode="singleTask"\n            android:screenOrientation="sensorLandscape"|' $A/AndroidManifest.xml
grep -q sensorLandscape $A/AndroidManifest.xml

# 2) tela cheia + tela sempre ligada
cp scripts/android/MainActivity.java $A/java/com/gdbp/tresnoites/MainActivity.java

# 3) ícone do app (usa PNGs normais no lugar do ícone adaptável padrão)
rm -rf $A/res/mipmap-anydpi-v26
cp -r scripts/android/res/. $A/res/

# 4) botão voltar do Android -> pausa / sai do jogo (ligado pelo index.html)
python3 - <<'PY'
import re
p='www/index.html'
s=open(p,encoding='utf-8').read()
hook='''<script>
(function(){var C=window.Capacitor;if(!C||!C.Plugins||!C.Plugins.App)return;var App=C.Plugins.App;
App.addListener('backButton',function(){if(window.__back&&window.__back())return;App.exitApp();});})();
</script>
</body>'''
if 'backButton' not in s:
    s=s.replace('</body>',hook)
    open(p,'w',encoding='utf-8').write(s)
PY
echo "Android configurado."
