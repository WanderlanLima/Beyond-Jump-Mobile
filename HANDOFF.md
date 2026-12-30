# HANDOFF — Beyond Jump Mobile

## Pedido
App Android "Beyond Jump Mobile" sobre o Wugen (submódulo em `engine/`,
patches em `patches/`), APK compilado e publicado por este repositório na
pre-release `android-latest`, com atualizador lendo o `update.json` daqui.

## Estado (30/12/2026)
- Feito: submódulo fixado em `79820b6`, patches 0001 (Gradle/Java) e 0002
  (Rust), camada `android/res/` (nome, textos, ícone provisório), workflow.
- Medido no CI, run 52852631685 (disparo manual com `chave_descartavel`):
  build verde; APK `io.github.wanderlanlima.beyondjump`, label "Beyond Jump
  Mobile", versionCode 8000005, 41 314 936 bytes, sem `.rgc/.rgs/.mp3/.ogg/
  .flac`, URL do catálogo e da página de releases dentro do `librugen.so`.
  Não publicado (o modo descartável não publica).
- Bloqueado: os runs da `main` com os secrets falham em "Confere a chave".
  O keystore (PKCS12, 1 chave privada) abre com `ANDROID_KEYSTORE_PASSWORD`,
  mas `ANDROID_KEY_ALIAS` (4 caracteres) não é o alias dessa chave.
- Não verificado: o APK num celular (instalação, tema Beyond, download do
  catálogo, atualizador).

## Próximo passo verificável
1. Ver o alias real: `keytool -list -v -keystore ARQUIVO | grep "Alias name"`.
2. Corrigir o secret `ANDROID_KEY_ALIAS` (e conferir `ANDROID_KEY_PASSWORD`).
3. Actions → APK Android → Run workflow na `main` (sem marcar
   `chave_descartavel`). Pronto quando a release `android-latest` tiver
   `beyond-jump-mobile.apk`, `.sha256` e `update.json`.
