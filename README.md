# Beyond Jump Mobile

O BEYOND JUMP ULTIMATE STARS no Android, rodando no motor
[Wugen](https://github.com/WanderlanLima/Wugen-engine) (Rust, MIT/Apache-2.0).
É um app separado do Wugen: os dois instalam lado a lado, cada um com seus
saves e sua pasta.

**Baixar:** <https://github.com/WanderlanLima/Beyond-Jump-Mobile/releases/download/android-latest/beyond-jump-mobile.apk>
(Android 8.0 ou mais novo, arm64). O próprio app avisa quando sai build nova.

## O que vem no APK e o que é baixado

O APK leva só o motor e os dados base que o Wugen já embute: a pasta `motif/`
do Wugen (temas, fontes, sons de menu) e os arquivos base do M.U.G.E.N 1.1b1 da
Elecbyte (`common1.cns`, `fightfx`, `common.snd`, `fight.snd`; CC BY-NC 3.0,
uso não comercial).

**Nenhum sprite, som ou música do BJUS entra neste repositório nem no APK.**
Personagens, cenários e músicas vêm do catálogo inteiro do
[Wugen-conteudo](https://github.com/WanderlanLima/Wugen-conteudo), baixados
pelo jogador quando ele quer:

    https://github.com/WanderlanLima/Wugen-conteudo/releases/download/catalogo/catalog.json

Em 30/12/2026 esse catálogo tinha 1063 itens: 495 personagens (`.rgc`), 391
cenários (`.rgs`) e 177 músicas, cada um com url, tamanho e sha256. O workflow
confere que nenhum `.rgc`, `.rgs`, `.mp3`, `.ogg` ou `.flac` entrou no APK.

Os mods em Lua e os cenários 3D (`.glb`) do BJUS original ficam de fora.

## Como está montado

| Caminho | O que é |
|---|---|
| `engine/` | Submódulo do Wugen-engine, fixado no commit `79820b6` (o `main` de 30/12/2026). Nunca é editado aqui dentro. |
| `patches/*.patch` | Mudanças no motor, aplicadas no CI por `scripts/aplicar-patches.sh`. |
| `android/res/` | Camada de recursos Android do BJUS: nome do app, textos que diziam "Wugen", ícone. Sobrescreve só esses recursos; o resto vem do Wugen. |
| `.github/workflows/android.yml` | Compila o APK e publica a pre-release `android-latest`. |

### O que muda no Wugen

| | Wugen | Beyond Jump Mobile | Onde |
|---|---|---|---|
| `applicationId` | `io.github.wanderlanlima.wugen` | `io.github.wanderlanlima.beyondjump` | `-PwugenApplicationId` |
| Nome do app | Wugen | Beyond Jump Mobile | `android/res/values/strings.xml` |
| Pasta no armazenamento | `Wugen/` | `BeyondJumpMobile/` | `-PwugenFolder` |
| Saves e pasta interna | do pacote do Wugen | do pacote do BJUS (o Android separa por `applicationId`) | — |
| Atualizador (`update.json`) | releases do Wugen-engine | releases **deste** repositório | `-PwugenUpdateUrl`, `-PwugenUpdateApk` |
| Página de notas da atualização | releases do Wugen-engine | releases deste repositório | `WUGEN_RELEASES_PAGE` |
| Tema de uma instalação nova | Strike | Beyond | `WUGEN_DEFAULT_THEME` |
| Catálogo | Wugen-conteudo | o mesmo, mas fixado na build | `WUGEN_DEFAULT_CATALOG` |
| Servidor online | `RUGEN_OFFICIAL_SERVER` | o mesmo (decisão em aberto, veja abaixo) | variável do repositório |

Os valores ficam no topo de `.github/workflows/android.yml` (`env:`).

### Os patches

Os dois patches não trocam nada do Wugen: eles **criam opções** cujo padrão é
exatamente o comportamento atual, e este repositório só passa os valores do
BJUS. Por isso dá para levá-los para o Wugen-engine como estão.

- `0001-android-opcoes-de-build.patch` (`android/app/build.gradle`,
  `Updater.java`, `Storage.java`): propriedades Gradle `wugenApplicationId`,
  `wugenUpdateUrl`, `wugenUpdateApk`, `wugenFolder` (viram `BuildConfig`) e
  `wugenResOverlay` (uma pasta `res/` cujos recursos sobrescrevem os do app,
  um a um, via source sets `debug`/`release`). Antes o `applicationId`, a URL
  do atualizador, o nome do APK e a pasta `Wugen` estavam fixos no código.
- `0002-rust-padroes-de-build.patch` (`catalog.rs`, `config.rs`, `update.rs`):
  `WUGEN_DEFAULT_CATALOG`, `WUGEN_DEFAULT_THEME` e `WUGEN_RELEASES_PAGE` lidos
  com `option_env!` na compilação. A variável `WUGEN_CATALOG` do Wugen continua
  valendo em tempo de execução no PC, mas no Android não há como defini-la,
  então o padrão precisava ser definível no build.

Se o submódulo for atualizado e um patch deixar de encaixar,
`scripts/aplicar-patches.sh` falha logo no começo do workflow dizendo qual.

### O que seria melhor virar opção no próprio Wugen

Tudo o que os patches fazem, para este repositório não precisar de patch
nenhum:

1. `applicationId`, nome do APK publicado e pasta compartilhada como
   propriedades Gradle (patch 0001).
2. URL do atualizador (`update.json`) e da página de releases (patches 0001
   e 0002).
3. Tema padrão e URL do catálogo definíveis na compilação (patch 0002).
4. Nome do app e textos que citam "Wugen" vindo de um único recurso
   (`app_name`) em vez de repetidos em sete strings; hoje a camada
   `android/res/` precisa reescrever cada uma delas, em inglês e português.
5. O esquema de link `rugen://` dos convites: os dois apps instalados
   respondem a ele, e o Android pergunta qual abrir.
6. As páginas do modo administrador (`adminscreen.rs`, `admin.rs`) apontam
   para o Wugen-engine. Só o dono usa esse modo, então ficaram como estão.

## Ícone

O ícone atual é **provisório**: as letras "BJ" em blocos brancos sobre azul,
feitas só para o app ter um ícone próprio. Para trocar pelos ícones do BJUS,
substitua em `android/res/`:

- `mipmap-anydpi-v26/ic_launcher.xml`: o ícone adaptativo (fundo, frente e
  versão monocromática);
- `drawable/bjm_icon_foreground.xml`: a frente (108×108 dp, com o desenho
  dentro do círculo central de 66 dp);
- `values/colors_bjm.xml`: a cor de fundo.

Com uma imagem PNG em vez de vetor, ponha `drawable-xxxhdpi/bjm_icon_foreground.png`
(432×432 px) e apague `drawable/bjm_icon_foreground.xml` (dois arquivos com o
mesmo nome em `drawable/` quebram o build).

## Assinatura

O workflow assina com os secrets do repositório (Settings → Secrets and
variables → Actions):

| Secret | O que é |
|---|---|
| `ANDROID_KEYSTORE_BASE64` | O arquivo `.keystore`/`.jks` em base64 |
| `ANDROID_KEYSTORE_PASSWORD` | Senha do keystore |
| `ANDROID_KEY_ALIAS` | Alias da chave |
| `ANDROID_KEY_PASSWORD` | Senha da chave |

Sem eles o APK é assinado com uma chave descartável (o run mostra um aviso) e
cada build nova **não instala por cima** da anterior: é preciso desinstalar
antes, o que apaga os saves internos. Crie a chave uma vez e guarde uma cópia:

```bash
keytool -genkeypair -v -keystore beyond-jump.jks -alias beyondjump -keyalg RSA -keysize 4096 -validity 36500
```

```bash
base64 -w0 beyond-jump.jks
```

O passo "Confere a chave" do workflow abre o keystore antes de compilar e diz
o que não bate (senha do keystore, alias, senha da chave) sem mostrar nenhum
valor. Um alias com espaço ou quebra de linha nas pontas é aceito com aviso.
Se o alias não existir e o keystore tiver uma única chave privada, ela é usada
(com aviso): é o caso de um `.p12` exportado pelo Windows
(`New-SelfSignedCertificate` + `Export-PfxCertificate`), em que o nome dado
fica só no certificado e o alias da chave é o GUID do contêiner.

Pode ser a mesma chave do Wugen ou outra; como o `applicationId` é outro, os
dois apps convivem de qualquer jeito.

## Servidor online (decisão em aberto)

O app usa o mesmo servidor oficial do Wugen (`RUGEN_OFFICIAL_SERVER`, padrão do
motor, com a mesma chave pública). Ou seja, hoje jogadores do Beyond Jump
Mobile e do Wugen se encontram no mesmo online. Para separar, crie a variável
`RUGEN_OFFICIAL_SERVER` (e `RUGEN_OFFICIAL_KEY`) em Settings → Secrets and
variables → Actions → Variables deste repositório apontando para outro
servidor.

## Compilar

O workflow roda a cada push na `main` (menos mudanças só em `.md`) e pelo
botão "Run workflow" na aba Actions, onde dá para escolher outras ABIs
(`arm64-v8a,armeabi-v7a` para celulares 32 bits antigos).

Para compilar fora do GitHub, os passos são os do workflow: clonar com
`--recurse-submodules`, rodar `scripts/aplicar-patches.sh`, depois
`reference/fetch.sh mugen && scripts/stage-data.sh` dentro de `engine/` e o
`./gradlew assembleRelease` de `engine/android` com as mesmas propriedades
`-P...` e variáveis `WUGEN_*` do passo "Build". Precisa de Java 17, Rust
stable com o alvo `aarch64-linux-android`, NDK 27.3.13750724 e a platform
android-36.

## Licenças

- Wugen-engine: MIT ou Apache-2.0.
- Arquivos base do M.U.G.E.N 1.1b1: Elecbyte, CC BY-NC 3.0 (uso não
  comercial).
- BEYOND JUMP ULTIMATE STARS e o conteúdo do catálogo pertencem aos seus
  autores; nada disso está neste repositório.
