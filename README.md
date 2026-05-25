# 🤖 Automação de Testes – Web & Mobile

Este projeto implementa automação de testes **Web** e **Mobile** utilizando Robot Framework, com foco em validação de fluxos de pesquisa em diferentes ambientes.

## 🚀 Tecnologias
Foram utilizadas as seguintes tecnologias para o desenvolvimento desse projeto

### Web
- Robot Framework
- Playwright

### Mobile
- Robot Framework
- Appium
- Android Emulator / Device físico

## 📋 Pré-requisitos

Necessário que tenha instalado a última versão do [Python](https://www.python.org/downloads/)\
Necessário que tenha instalado a última versão do [Visual Studio Code](https://code.visualstudio.com/download)\
Necessário que tenha instalado a última versão do [GIT](https://git-scm.com/downloads)\
Necessário que tenha instalado a última versão do [Node.js®](https://nodejs.org/pt/download/)\
Necessário que tenha instalado a última versão do [Android Studio](https://developer.android.com/studio?hl=pt-br)\
Necessário que tenha instalado a ultima versão do [Java JDK](https://www.oracle.com/java/technologies/downloads/)

## 🔧 Instalação

Ao abrir o VS code, execute os passos abaixo para baixar o projeto:
1) Clique na opção Source Control (CTLR+Shift+G G);
2) Clique em "Clone Repository";
3) E digite o seguinte caminho:
```
https://github.com/alinefds/automacao_fast2mine.git
```
4) E selecione a pasta onde será armazenado o projeto.

## ⚙️ Executando os testes
Antes de iniciar o projeto, precisamos instalar todas a libraries necessárias para a execução dos testes automatizados. Para isso, executaremos o seguinte comando no terminal do vs code após abrir devidamente o projeto:
```
pip install --upgrade -r requirements.txt
```
- Web (se usar browser automation):
```
rfbrowser init
```
- Mobile:
```
npm install -g appium
```

## 🌐 Execução Web

Rodar testes por ambiente:
```
robot -d ./reports/web -v ambiente:amazon -i pesquisa_web .
```
```
robot -d ./reports/web -v ambiente:DuckDuckGo -i pesquisa_web .
```
```
robot -d ./reports/web -v ambiente:estanteVirtual -i pesquisa_web .
```


## 📱 Execução Mobile

Antes de rodar:

- Emulador ou device conectado

```
adb devices
```
- Appium server ativo
```
npx appium
```
Rodar testes por ambiente:

```
robot -d ./reports/mobile -v ambiente:amazon -i pesquisa_mobile .
```
```
robot -d ./reports/mobile -v ambiente:DuckDuckGo -i pesquisa_mobile .
```
```
robot -d ./reports/mobile -v ambiente:estanteVirtual -i pesquisa_mobile .
```

## 📊 Reports
Após execução, os relatórios são gerados automaticamente em:

Web:
./reports/web

Mobile:
./reports/mobile

## ⚙️ Estratégia

- Page Object Model para Web e Mobile
- Reutilização de keywords
- Execução por tags
- Suporte a múltiplos ambientes via variável `ambiente`