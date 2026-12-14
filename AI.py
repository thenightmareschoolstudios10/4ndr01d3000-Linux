#!/usr/bin/env python3
"""Andy, an interactive assistant powered by a local Ollama model."""

import json
import os
import urllib.error
import urllib.request


MODEL = os.environ.get("OLLAMA_MODEL", "llama3.2")
OLLAMA_HOST = os.environ.get("OLLAMA_HOST", "http://127.0.0.1:11434").rstrip("/")
SYSTEM_PROMPT = (
    "O teu nome e Andy, o assistente do 4ndr01d3000. Responde em portugues "
    "e conversa naturalmente, com clareza e honestidade. Podes ajudar com "
    "perguntas gerais e explicar os comandos do sistema: p41nt abre a app "
    "de pintura; ficheiros lista desenhos; ver NOME mostra um desenho; "
    "apagar NOME remove um desenho; ajuda lista os comandos. Nao afirmes "
    "que executaste comandos nem que tens acesso ao computador: es apenas "
    "um assistente de conversa."
)
MAX_HISTORY_MESSAGES = 20


def ask_ollama(messages):
    payload = json.dumps(
        {"model": MODEL, "messages": messages, "stream": False}
    ).encode("utf-8")
    request = urllib.request.Request(
        f"{OLLAMA_HOST}/api/chat",
        data=payload,
        headers={"Content-Type": "application/json"},
        method="POST",
    )
    with urllib.request.urlopen(request, timeout=120) as response:
        result = json.loads(response.read().decode("utf-8"))
    if not isinstance(result, dict):
        raise ValueError("Ollama devolveu uma resposta invalida.")
    message = result.get("message", {})
    if not isinstance(message, dict):
        raise ValueError("Ollama devolveu uma resposta invalida.")
    content = message.get("content")
    if not isinstance(content, str) or not content.strip():
        raise ValueError("Ollama devolveu uma resposta vazia ou invalida.")
    return content.strip()


def print_connection_help(error):
    print(f"\n[Andy] Nao consegui ligar ao Ollama em {OLLAMA_HOST}.")
    print(f"Detalhe: {error}")
    print("Inicia o servico Ollama e confirma que esta acessivel nesse endereco.")


def main():
    print(f"\n[Andy] Ola! Sou o Andy, ligado ao Ollama ({MODEL}).")
    print('[Andy] Escreve "sair" para voltar ao sistema ou "/limpar" para limpar a conversa.\n')
    history = []

    while True:
        try:
            question = input("Tu> ").strip()
        except (EOFError, KeyboardInterrupt):
            print()
            return
        if not question:
            continue
        if question.lower() == "sair":
            return
        if question.lower() == "/limpar":
            history.clear()
            print("[Andy] Conversa limpa.\n")
            continue

        history.append({"role": "user", "content": question})
        messages = [{"role": "system", "content": SYSTEM_PROMPT}]
        messages.extend(history[-MAX_HISTORY_MESSAGES:])
        try:
            answer = ask_ollama(messages)
        except urllib.error.HTTPError as error:
            details = error.read().decode("utf-8", errors="replace")
            if error.code == 404 or (
                "model" in details.lower() and "not found" in details.lower()
            ):
                print(f"\n[Andy] O modelo {MODEL!r} nao esta disponivel.")
                print(f"Instala-o com: ollama pull {MODEL}\n")
            else:
                print(f"\n[Andy] Ollama respondeu com HTTP {error.code}: {details}\n")
            history.pop()
            continue
        except (urllib.error.URLError, TimeoutError) as error:
            print_connection_help(error)
            history.pop()
            continue
        except (json.JSONDecodeError, ValueError) as error:
            print(f"\n[Andy] Resposta invalida do Ollama: {error}\n")
            history.pop()
            continue

        history.append({"role": "assistant", "content": answer})
        print(f"\n[Andy] {answer}\n")


if __name__ == "__main__":
    main()
