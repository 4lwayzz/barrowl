# 3 Noites no GDBP — versão Android

Este projeto empacota o jogo (HTML5) como app Android usando o Capacitor.
O jogo já foi ajustado para celular: toque nos botões, lanterna/limpar com multitoque,
botão ⏸ de pausa, botão voltar do Android, tela sempre horizontal, tela cheia e
tela que não apaga. A pasta `www/index.html` é o jogo.

## Jeito mais fácil: gerar o APK no GitHub (sem instalar nada)

1. Crie uma conta em github.com (grátis) e um repositório novo (pode ser privado).
2. Envie todos os arquivos desta pasta para o repositório, mantendo as pastas:
   `www/`, `scripts/`, `package.json`, `package-lock.json`, `capacitor.config.json`,
   `.gitignore`.
3. Crie o arquivo do workflow: no repositório, **Add file → Create new file**, digite o nome
   `.github/workflows/build-apk.yml` e cole o conteúdo do arquivo que está nessa mesma pasta
   do zip. Clique em **Commit changes**.
4. Abra a aba **Actions**. O build começa sozinho (leva uns 5 a 10 minutos).
   Se não começar, clique em "Gerar APK" → **Run workflow**.
5. Quando ficar verde, abra a execução e baixe o arquivo **3-noites-no-gdbp-apk**
   (é um .zip com o `app-debug.apk` dentro).

## Instalar no celular

1. Passe o `app-debug.apk` para o celular (cabo, Drive, WhatsApp...).
2. Abra o arquivo. O Android vai pedir para permitir instalar de fontes desconhecidas — permita.
3. Instale e abra "3 Noites no GDBP".

## Jeito alternativo: Android Studio (no PC)

Precisa de Node.js 20+, Java 21 e Android Studio.

    npm install
    npx cap add android
    bash scripts/setup-android.sh
    npx cap sync android
    npx cap open android

No Android Studio: **Build → Build Bundle(s) / APK(s) → Build APK(s)**.

## Se você editar o jogo

Mude `www/index.html`, suba de novo para o GitHub e o APK é gerado outra vez.
O APK gerado é de debug (assinado com chave de teste): serve para instalar e jogar,
mas não para publicar na Play Store.
