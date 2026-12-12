# D&D Tex Templates - Cartas de Itens e NPCs

Este projeto foi desenvolvido para criar cartas de RPG (Itens Mágicos e NPCs) no formato padrão de cartas (6.5cm x 9.5cm), com um visual elegante de pergaminho. Ele inclui automação para criação de arquivos e um sistema inteligente de impressão em folhas A4.

## Estrutura do Projeto

```text
DnD Templates/
├── .vscode/
│   └── tasks.json
├── documentos/
│   ├── itens/
│   ├── npcs/
│   └── imprimir_cartas/
├── templates/
│   ├── item-card.sty
│   ├── npc-card.sty
│   ├── template_item.tex
│   └── template_npc.tex
├── criar_carta.sh
└── README.md
```

## Pré-requisitos

*   **TeX Live** (ou MiKTeX) instalado no sistema.
*   **VS Code** com a extensão **LaTeX Workshop**.
*   **Bash** (Linux/macOS ou WSL no Windows).
*   *Opcional:* Imagens com fundo transparente (`.png`).

---

## Como Criar uma Nova Carta (Automático)

A forma mais fácil e rápida de criar uma carta é usando as tarefas configuradas no VS Code.

1. Abra o projeto no VS Code.
2. Pressione `Ctrl + Shift + B` (ou vá em **Terminal > Run Task**).
3. Escolha a opção:
   *   **Criar Novo Item Mágico**
   *   **Criar Novo NPC**
4. Um popup aparecerá no topo da tela pedindo o nome da carta (ex: `Espada Longa Flamejante`).
5. Digite o nome e aperte `Enter`.

**O que acontece nos bastidores?**
O script `criar_carta.sh` vai:
*   Criar a pasta em `documentos/itens/espada_longa_flamejante/`.
*   Copiar o template e substituir o nome.
*   Sanitizar o nome (tirar acentos e espaços).

---

## Como Editar uma Carta

Abra o arquivo `.tex` gerado (ex: `documentos/itens/espada_longa_flamejante/espada_longa_flamejante.tex`).

### Frente da Carta (`\frenteitem`)
*   **Nome:** O nome já vem preenchido pelo script, mas você pode usar `\\` para quebrar linha se for muito grande.
*   **Descrição:** Texto da lore que fica na faixa inferior.
*   **Imagem:** Coloque o nome do arquivo (ex: `espada.png`). A imagem deve estar na mesma pasta do arquivo `.tex`.
*   **Tamanho da Imagem:** O comando aceita dois parâmetros opcionais: `\frenteitem[height=5cm][0.5cm]`. O primeiro muda a altura da imagem, o segundo a posição vertical (yshift).

### Verso da Carta (`\versoitem`)
*   **Tipo, Raridade e Sintonia:** Textos simples.
*   **Habilidades:** Efeitos mecânicos do item. Use `\textbf{Nome da Habilidade.}` para destacar.

---

## Como Imprimir as Cartas

O projeto usa o pacote `standalone` para compilar os arquivos `.tex` individuais automaticamente e posicioná-los em uma folha A4 para impressão.

1. Abra o arquivo `documentos/imprimir_cartas/imprimir_cartas.tex`.
2. Adicione os caminhos dos arquivos `.tex` das cartas que você quer imprimir na lista (sem a extensão `.tex`):
   ```latex
   \gerarfolha{3}{1}{
       ../itens/espada_longa_flamejante/espada_longa_flamejante,
       ../npcs/ka/ka
   }
   ```
3. Compile o `imprimir_cartas.tex`.

**Formato de Impressão:**
*   O script organiza **3 cartas por folha** (em colunas).
*   A carta da frente fica na parte de cima e o verso fica na parte de baixo, rotacionado 180º.
*   Basta imprimir em uma folha A4 normal e cortar no meio (ou dobrar) para ter cartas frente e verso perfeitas.

---

## Dicas e Solução de Problemas

*   **Erro `File 'item-card.sty' not found`:** Certifique-se de que o caminho no `\usepackage` está correto em relação à pasta onde o `.tex` está. (Ex: se o `.tex` está em `documentos/itens/nome/`, o caminho para o template é `../../../templates/item-card`).
*   **Imagens com fundo branco:** Use um editor de imagens para remover o fundo e salve como `.png` transparente. O fundo do pergaminho só aparece se a imagem for transparente.
*   **Margens de Impressora:** Se a impressora cortar as bordas, adicione um pequeno deslocamento no `imprimir_cartas.tex` usando `xshift` e `yshift`.