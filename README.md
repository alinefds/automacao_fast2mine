# Automação sobre filtro de pesquisa
Projeto responsável por prover os scripts de automação de testes.

## 🚀 Começando
Essas instruções permitirão que você obtenha uma cópia do projeto em operação na sua máquina local para fins de desenvolvimento e teste.

### 📋 Pré-requisitos
Necessário que tenha instalado a ultima versão do [Python](https://www.python.org/downloads/).<br>
Necessário que tenha instalado a ultima versão do [Visual Studio Code](https://code.visualstudio.com/download)<br>
Necessário que tenha instalado a ultima versão do [GIT](https://git-scm.com/downloads)<br>
Necessário que tenha instalado a ultima versão do [Node.js®](https://nodejs.org/pt/download/)

### 🔧 Instalação
Ao abrir o VS code, execute os passos abaixo para baixar o projeto:
1) Clique na opção Source Control (CTLR+Shift+G G);
2) Clique em "Clone Repository";
3) E digite o seguinte caminho:
```

```
4) E selecione a pasta onde será armazenado o projeto.


## ⚙️ Executando os testes
Antes de iniciar o projeto, precisamos instalar todas a libraries necessário para a execução dos testes automatizados. Para isso, executaremos o seguinte comando no terminal do vs code após abrir devidamente o projeto:
```
pip install --upgrade -r requirements.txt
```
```
rfbrowser init
```

Após isso, para executar os testes, execute o seguinte comando:
```
robot -d ./reports -v ambiente:amazon -i pesquisa .
```
```
robot -d ./reports -v ambiente:DuckDuckGo -i pesquisa .
```
```
robot -d ./reports -v ambiente:estanteVirtual -i pesquisa .
```
