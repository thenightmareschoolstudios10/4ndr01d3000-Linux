# 4ndr01d3000 — Debian

Esta versao corre em Debian e outras distribuicoes Linux com Bash e Python 3.
Os ficheiros `.cmd` e `.bat` originais para Windows continuam na pasta.

## Iniciar

```bash
cd /caminho/para/4ndr01d3000
chmod +x boot.sh KERNEL.sh P41NT.sh
./boot.sh
```

Tambem podes iniciar sem permissao de execucao com `bash boot.sh`.

## Andy com Ollama

O Andy usa a API local do Ollama e o modelo `llama3.2`; nao tem respostas
predefinidas como alternativa quando a IA esta indisponivel. Instala Ollama
seguindo as instrucoes oficiais para Debian/Linux e prepara o modelo:

```bash
sudo systemctl enable --now ollama
ollama pull llama3.2
```

Se a tua instalacao nao usar um servico systemd, inicia Ollama com `ollama serve`.
Deixa Ollama ativo e inicia o sistema. O comando `ia` abre o Andy.
Se o Ollama ou o modelo nao estiverem disponiveis, o Andy mostra o erro e
indica como corrigir. O Python 3 usa apenas a biblioteca padrao.

Podes configurar outro endereco ou modelo atraves das variaveis de ambiente
`OLLAMA_HOST` (por omissao `http://127.0.0.1:11434`) e `OLLAMA_MODEL`
(por omissao `llama3.2`).

## Comandos

Escreve `ajuda` no sistema. Os desenhos sao guardados em
`MEMORIA/P41NT/*.p41`; os nomes aceitam letras, numeros, `_` e `-`.
