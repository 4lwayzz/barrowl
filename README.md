Caution

Esse é o unico port de fnaf gdbp que vai existir, sim irá ter outras versoes porém por enquanto é apenas isso.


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
