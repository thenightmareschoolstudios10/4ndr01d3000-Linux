@echo off
setlocal EnableExtensions EnableDelayedExpansion
echo.
echo  [Andy] Ola! Sou o Andy, o assistente do 4ndr01d3000.
echo  [Andy] Pergunta-me algo ou escreve "sair" para voltar.
echo.

:ask
set "q="
set /p "q=Tu> "
if "!q!"=="" goto :ask
if /i "!q!"=="sair" exit /b 0

echo(!q!| findstr /i /r "\<pintar\> \<desenhar\> \<p41nt\> \<pincel\>" >nul && (
  echo  [Andy] Escreve "p41nt" no sistema. Usa "X Y" para pintar, "B 1-5" para mudar de pincel
  echo  [Andy] e "GUARDAR nome" para gravar o desenho na memoria.
  goto :ask
)
echo(!q!| findstr /i /r "\<guardar\> \<ficheiros\> \<memoria\> \<abrir\>" >nul && (
  echo  [Andy] Os desenhos ficam na pasta MEMORIA\P41NT. Usa "ficheiros" para os listar
  echo  [Andy] e "ver nome" para os mostrar. Dentro do P41NT usa "ABRIR nome".
  goto :ask
)
echo(!q!| findstr /i /r "\<apagar\> \<eliminar\> \<remover\>" >nul && (
  echo  [Andy] No sistema usa "apagar nome". No P41NT usa "NOVO" para limpar a tela.
  goto :ask
)
echo(!q!| findstr /i /r "\<ajuda\> \<comandos\> \<comandos\>" >nul && (
  echo  [Andy] Escreve "ajuda" no sistema para veres todos os comandos.
  goto :ask
)
echo(!q!| findstr /i /r "\<ola\> \<oi\> \<bom\>" >nul && (
  echo  [Andy] Ola! Em que posso ajudar?
  goto :ask
)
echo  [Andy] Nao percebi. Tenta perguntar sobre pintar, guardar, apagar ou comandos.
goto :ask
