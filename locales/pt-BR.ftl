## Shared

off = Off
on = On
decrease = Diminuir
increase = Aumentar
reveal = Mostrar senha
previous = Anterior
next = Próximo
close = Fechar
clear-filter = Limpar filtro
cancel = Cancelar
done = Concluído
day ={ $day } de { $month ->
    [1] jan
    [2] fev
    [3] mar
    [4] abr
    [5] mai
    [6] jun
    [7] jul
    [8] ago
    [9] set
    [10] out
    [11] nov
   *[12] dez
} de { $year }
# A number's marks: between thousands, before decimals.
number-group = .
number-decimal = ,

## Tray: Windows menu words

tray-open = Abrir Impulse
tray-stop = Parar todos os trainers
tray-overlay = Overlay
tray-quit = Sair

## Failures: a kind's words fit after "It could not be loaded:"

failure-offline = sem conexão
failure-server = o servidor não enviou o arquivo: tente de novo mais tarde
failure-no-browser = o Microsoft Edge WebView2 Runtime não está instalado
failure-signed-out = sem login
failure-full = sem espaço livre
failure-not-found = não encontrado
failure-unsupported = ainda sem suporte
failure-setup-needed = falta uma configuração: veja Configurações, Fontes
failure-game-not-found = jogo não encontrado
failure-launch-failed = o launcher não conseguiu iniciar o jogo: o log tem os detalhes
failure-not-started = o jogo não iniciou a tempo: verifique o launcher dele e tente de novo
failure-not-running = o jogo não foi iniciado a tempo: inicie o jogo e tente de novo
failure-external-launch = este trainer só funciona com um jogo que você inicia: inicie o jogo e depois pressione Conectar
failure-game-exited = o jogo fechou antes de o trainer entrar
failure-refused = recusado
failure-elevated = o jogo está rodando como administrador: reinicie o Impulse como administrador
failure-protected = a proteção do jogo bloqueia trainers
failure-needs-64 = o trainer precisa da versão de 64 bits do jogo: inicie essa
failure-needs-32 = o trainer precisa da versão de 32 bits do jogo: inicie essa
failure-load-failed = não foi possível carregar o trainer no jogo: o log tem os detalhes
failure-trainer-failed = o trainer não iniciou no jogo: o log tem os detalhes
failure-restart = o jogo já está em execução: feche-o e depois inicie-o por aqui
failure-internal = algo deu errado: o log tem os detalhes
failure-place = { $why }: veja Configurações, Fontes

## Page

catalog-failed-tag = [ Sem catálogo ]
catalog-failed = Catálogo de jogos indisponível
catalog-failed-body = Não deu para baixar o catálogo: { $why }. O Impulse tenta de novo na próxima vez que iniciar.
trouble-network-blocked-title = O acesso do Impulse à internet está bloqueado
trouble-network-blocked = Um firewall ou antivírus está bloqueando o acesso (erro 10013 do Windows). Libere o Impulse.exe lá e reinicie o Impulse.
library-filter = filtrar
picker-filter = nome do jogo
picker-find-filter = jogo, configuração ou ação
page-search-everything = buscar tudo
page-search-key = Ctrl K
page-add-game = Adicionar jogo
page-get-on = Obter em { $store }
page-add-manually = Adicionar jogo manualmente...
page-signed-out = Sem login
page-admin = Executando como administrador: jogos abertos como administrador também conectam
page-overlay = Overlay
# page-process = Process
page-overlay-mode = Modo do overlay
page-hotkeys = Atalhos
page-inherited = { $value } · Padrão
page-star = Adicionar aos favoritos
page-unstar = Remover dos favoritos
page-hide = Ocultar da lista
page-unhide = Mostrar na lista
page-hidden = { $name } ocultado da lista
page-folder = Abrir a pasta do jogo
page-launcher = Abrir em { $launcher }
page-source = Opções do jogo
page-menu-game = Jogo
# page-game-source = Game source
page-engines = Motores
page-tab-none = Nenhum
page-tab-mods = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
page-tables = Tabelas
page-tables-yours = Suas tabelas
page-table-import = Importar tabela…
page-table-all = Todas as tabelas
page-table-settings = Configurações
page-table-remove = Remover deste jogo
page-table-none = Nenhuma tabela ainda
page-table-yours = Seu arquivo
page-table-removed = { $name } removido deste jogo
page-undo = Desfazer
page-table-mods = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
page-table-wait = { $count } em espera
page-as-settings = Como nas configurações
page-custom = Manual
page-live = Ativo
page-active = { $active ->
    [0] { $active }/{ $total } ativos
    [one] { $active }/{ $total } ativo
   *[other] { $active }/{ $total } ativos
}
page-idle = Off
page-log = Log
page-hotkeys-on = Atalhos on
page-hotkeys-off = Atalhos off
disclaimer-title = Antes de começar
disclaimer-lead = O Impulse é um app não oficial para sua conta { $sources }, não criado nem endossado por { $sources }.
disclaimer-does = O que o Impulse faz
disclaimer-does-sign-in = Faz login na sua conta.
disclaimer-does-ask = Busca seus jogos, trainers e mapas em { $sources }.
disclaimer-does-download = Baixa componentes ausentes só quando você clicar em Baixar.
disclaimer-does-local = Mantém seu login e suas configurações neste PC.
disclaimer-not = O que o Impulse não faz
disclaimer-not-password = Não salva sua senha nem a envia para outro lugar além de { $sources }.
disclaimer-not-change = Não altera sua conta nem o app { $sources }.
disclaimer-not-analytics = Não coleta estatísticas de uso nem envia nada sobre você aos desenvolvedores.
disclaimer-ban-risk = Trainers e tabelas podem causar banimento em jogos online. Tabelas são para single-player. Use por sua conta e risco.
disclaimer-everyone = Para todos
disclaimer-account = Sua conta { $sources }
disclaimer-turn-off = Desativar
disclaimer-understand = Entendi
first-step-engines = Motores
first-step-agree = Concordar
first-step-setup = Configurar
engines-title = O que o Impulse deve rodar?
engines-body = Escolha um ou os dois. Você pode mudar isso depois em Configurações, Fontes. O que ficar desativado não é baixado nem exibido.
engines-needs = Precisa de
engines-both = Os dois: cada jogo alterna entre eles
first-setup-title = Configurar
first-continue = Continuar
first-back = Voltar
first-finish = Concluir
first-finish-without = Concluir sem isso
first-folder-pick = Escolher pasta...
first-folder-change = Escolher outra pasta...
first-sign-in = Entrar em { $sources }
first-signed-in = Conectado como { $name }
disclaimer-accept = Concordo
disclaimer-exit = Sair
signed-out-title = Falha no login
signed-out-body = O Impulse não conseguiu fazer login em { $sources }. Confira se o app está instalado, se a conta está conectada neste PC e se há conexão com a internet. Depois, tente de novo. Sem login, os trainers não carregam.
signed-out-no-browser = O Impulse acessa { $sources } pelo Microsoft Edge WebView2 Runtime, que não está instalado neste PC. Instale-o e tente de novo. Os trainers não carregam enquanto isso não funcionar.
signed-out-get-browser = Obter WebView2
signed-out-retry = Tentar de novo
signed-out-why = Motivo: { $why }
signed-out-trying = Entrando…
signed-out-close = Fechar
signed-out-form-title = Entrar
signed-out-unofficial = Login não oficial
signed-out-form-body = O Impulse não é feito por { $sources }. Sua senha vai só para { $sources } e não fica salva.
signed-out-login = E-mail ou nome de usuário
signed-out-password = Senha
signed-out-sign-in = Entrar
signed-out-confirm = Confirme que você é humano na janela menor
signed-out-no-account = Não tem uma conta?
signed-out-sign-up = Criar uma
signed-out-reset = Esqueceu a senha?
setup-title = Componentes
setup-title-missing = Faltando
setup-body = O Impulse precisa deles para fazer login e rodar os trainers.
setup-missing = Não está neste PC
setup-download = Baixar
setup-update = Atualizar para { $version }
setup-cancel = Cancelar
setup-retry = Tentar de novo
setup-why = Motivo: { $why }
setup-installing = Instalando…
setup-progress = { $done } de { $total } MB
setup-progress-open = { $done } MB
setup-check = Verificar atualizações
setup-checking = Verificando…
setup-current = Tudo está atualizado
page-minimize = Minimizar
page-maximize = Maximizar
page-restore = Restaurar

## Library

library-favorites = Favoritos
library-games = Jogos
library-hidden = Ocultos
library-show-hidden = Mostrar jogos ocultos
library-no-match = Sem resultados
library-filtered = { $shown } de { $total }
library-no-trainers = Ocultos pelo filtro de trainer
library-show-all = Incluir todos os jogos
library-add = Jogo
library-add-game = Adicionar um jogo
library-resize = Redimensionar a lista de jogos
library-live = Ativo
library-waiting = Aguardando
library-update = Atualizar
library-no-trainer = Sem trainer
library-engine-count = { $engine } { $count }
library-menu = Opções da lista
library-actions = Ações do jogo
library-start-alone = Iniciar sem mods
library-sort = Ordenar
library-sort-played = Jogado por último
library-played-on = Jogado por último em { $date }
library-sort-most = Mais jogados
library-sort-name = Nome A-Z
library-sort-name-back = Nome Z-A
library-trainer-only = Só jogos com trainer
library-scanning-tag = [ Buscando ]
library-scanning = Buscando jogos instalados
library-scanning-body = Conferindo o catálogo e as instalações dos launchers.
library-empty-tag = [ Sem jogos ]
library-empty = Nenhum jogo instalado detectado
library-empty-body = O Impulse procura jogos que tenham trainer nas instalações da Steam, Epic, GOG, Ubisoft, Xbox, Rockstar e EA.
# library-source-own = Own .exe
# library-source-show = Show in folder
library-source-add = Adicionar .exe
library-source-change = Trocar .exe
library-source-remove = Remover .exe
library-source-trainer = Trocar trainer...
library-source-own-trainer = Trainer próprio
library-source-import = Importar { $name }...
library-import-pick = Escolher arquivo
library-imported = { $name } agora é o trainer deste jogo
library-held = Em uso por um jogo em execução
import-title = Importando { $name }
import-replace-title = Substituir { $name }?
import-done = { $name } importado
import-unlinked = { $name } importado, não definido como trainer deste jogo
import-failed = Não importado
import-replace-failed = O novo arquivo não foi usado
import-copied = { $done } de { $total }
import-holds = O que contém
import-wait-hint = ajustáveis depois que o script for ativado
import-hotkeys = { $count ->
    [one] 1 atalho do arquivo
   *[other] { $count } atalhos do arquivo
}
import-hotkeys-hint = redefina como os de qualquer trainer
import-single = Só single-player: grava na memória do jogo.
import-checked = { $file } foi verificado.
import-mods = Mods
import-added = { $count ->
    [0] 0 adicionados
    [one] 1 adicionado
   *[other] { $count } adicionados
}
import-removed = { $count ->
    [0] 0 removidos
    [one] 1 removido
   *[other] { $count } removidos
}
import-kept = { $count ->
    [0] 0 mantidos
    [one] 1 mantido
   *[other] { $count } mantidos
}
import-yours = Seus dados
import-yours-kept = Atalhos, fixados e coleções dos mods mantidos continuam salvos
import-serves = { $count ->
    [one] Atende a 1 jogo
   *[other] Atende a { $count } jogos
}
import-replace = Substituir
import-replaced = { $name } substituído
import-stays = { $name } continua como estava.
import-another = Escolher outro arquivo
import-more = { $names } e mais { $count }
sources-tables-empty = Nenhuma tabela ainda
sources-tables-empty-hint = Importe uma pela aba Cheat Engine de um jogo, ou solte um arquivo .CT na janela.
sources-table-serves = atende a { $games }
sources-table-serves-none = não atende a nenhum jogo no momento
sources-table-replace = Substituir por um arquivo mais novo
sources-table-show = Mostrar arquivo
sources-table-delete = Excluir
sources-table-delete-title = Excluir { $name }?
sources-table-delete-serves = { $count ->
    [one] Ela atende a { $games }.
   *[other] Ela atende a { $count } jogos: { $games }.
}
sources-table-delete-serves-none = Ela não atende a nenhum jogo no momento.
sources-table-delete-goes = Os fixados, atalhos e coleções dela vão junto. O arquivo no seu disco continua lá.
sources-table-not-deleted = Não excluída: { $why }
sources-table-code-trusted = Código confiável
sources-table-code-off = Código desativado
sources-table-code-trust = Confiar no código
sources-table-code-keep-off = Manter código desativado
sources-table-code-failed = Não alterado: { $why }
code-title = Esta tabela executa código próprio
code-cheats = Registros que o executam
code-more = e mais { $count }
code-hint = Perguntado uma vez por tabela. Se ficarem desativados, aparecem como sem suporte. Mude isso em Configurações, Fontes.
code-keep-off = Manter desativados
code-trust = Confiar nesta tabela
library-source-version = Versão
library-version-current-latest = Mais recente
library-version-newest = { $date } (mais recente)
library-version-undated = Sem data
library-version-loading = Carregando...
library-version-none = Nenhuma versão listada
library-version-reset = Saiu um trainer mais novo: a versão escolhida foi redefinida

## Picker

picker-title = Adicionar jogo
picker-owned = Encontramos mais de um jogo. Qual deles é o certo?
picker-unowned = Sem resultados no catálogo. Busque pelo nome.
picker-in-library = { $store }  Na biblioteca
picker-prompt = Selecione o .exe do jogo
picker-trainer-title = Escolher um trainer
picker-trainer = Primeiro as outras lojas, depois por nome: um trainer de outra versão pode não servir
picker-in-use = Em uso
picker-find-title = Buscar
picker-find = Jogos, configurações e ações · ↑ ↓ para escolher, Enter para abrir
picker-switch = Mudar para { $engine }
picker-recent = Recentes
picker-none = Nada encontrado
add-program = Programa
add-trainer = Trainer
add-change = Alterar
add-yes = Adicionar
add-named-catalog = Chamado { $name }, do catálogo
add-named-folder = Chamado { $name }, da pasta
add-match-name = { $engine }: { $name }
add-match = correspondência do catálogo
add-no-trainer = ainda sem trainer
add-in-library = na sua biblioteca
add-find = Procurar no catálogo...
add-find-hint = nada correspondeu: escolha pelo nome
add-import-hint = um arquivo { $files } que você baixou
add-none = Nenhum por enquanto
add-none-hint = adicione um depois na página do jogo

## Drop

drop-import = Solte para importar
drop-import-for = { $kind } para { $game }
drop-open = Abra um jogo primeiro
drop-busy = Pare o trainer primeiro
drop-open-for = Depois solte { $kind } aqui
drop-add = Solte para adicionar um jogo
drop-refused = Solte um arquivo: { $types }

## Cheats

cheats-failed-tag = [ Sem dados ]
cheats-failed = Lista de mods não baixada
cheats-failed-body = Não foi possível baixar: { $why }. O Impulse tenta de novo ao abrir o jogo.
cheats-filter = Buscar mods, caminhos ou atalhos
cheats-all = Todos
cheats-layout = Exibição
cheats-auto = Auto
cheats-list = Lista
cheats-grid = Grade
cheats-collection = Coleção
cheats-toggle = Liga/desliga
cheats-reveal = Mostrar na lista
cheats-match = { $name } { $count }
cheats-state = Valor / estado
cheats-filter-key = Ctrl F
cheats-pinned = Fixados
cheats-kept = Depois do primeiro download, a lista fica salva neste PC.
cheats-notes = Leia antes de jogar
cheats-no-trainer-tag = [ Sem trainer ]
cheats-no-trainer = Ainda sem trainer para { $game }
cheats-no-trainer-body = Este jogo ainda não tem trainer. Quando sair um, o Impulse avisa na biblioteca.
cheats-other-store = Ainda não há um para esta loja, mas a versão de { $store } tem. As versões podem variar entre lojas, então pode não servir na sua.
cheats-use-trainer = Usar o trainer de { $store }
cheats-other-trainer = Outro trainer...
cheats-not-installed = Não instalado · adicione o jogo para usar os mods
cheats-loading-tag = [ Carregando ]
cheats-loading = Carregando a lista de mods
# Optional selector: $count
cheats-shown = { $count ->
    [0] { $shown } mods
    [one] { $shown } mod
   *[other] { $shown } mods
}
cheats-filtered = { $shown } de { $total } mods
cheats-hidden = Opções da lista · { $count ->
    [one] 1 oculta
   *[other] { $count } ocultas
}
cheats-clashes = { $count ->
    [one] Opções da lista · 1 conflito de atalho
   *[other] Opções da lista · { $count } conflitos de atalho
}
cheats-all-hidden = Todas as categorias estão ocultas
cheats-no-visible-match = Nenhum resultado nas categorias visíveis
cheats-no-match = Nenhum mod encontrado
cheats-no-pinned = Nenhum mod fixado encontrado
cheats-no-active = Nenhum mod ativo encontrado
cheats-no-saved = Nenhum mod salvo encontrado
cheats-updated = Jogo atualizado
cheats-updated-body = O trainer ainda não é compatível com esta versão do jogo. Alguns mods podem não funcionar até sair uma atualização do trainer.
cheats-retired = Trainer descontinuado
cheats-retired-body = Não recebe mais atualizações e pode funcionar só em versões antigas do jogo.
cheats-refused = { $count ->
    [one] 1 mod não foi aplicado: o trainer pode não servir para esta versão do jogo
   *[other] { $count } mods não foram aplicados: o trainer pode não servir para esta versão do jogo
}
cheats-refused-body = Eles ficam marcados abaixo durante esta sessão.
cheats-refused-show = Mostrar
cheats-refused-all = Mostrar todos
cheats-set = Usar
cheats-add = Adicionar
cheats-apply = Aplicar
cheats-choose = Escolher…
cheats-set-done = OK
cheats-send = Enviar
cheats-actions = Ações
cheats-sent = Enviado
cheats-game = Jogo
cheats-game-tip = No jogo: { $value }
cheats-sent-tip = Enviado: { $value }
cheats-value = valor
cheats-text = texto
cheats-bytes = bytes hex
cheats-not-applied = Não aplicado
cheats-execute = Ativar
cheats-execute-done = Feito
cheats-save = Salvar
# Optional selector: $count
cheats-saved = { $count ->
    [one] { $saved } salvo
   *[other] { $saved } salvos
}
cheats-save-tip = Os mods ativos no fim da sessão são reativados na próxima.
cheats-unsaved = O trainer não permite manter este mod com Salvar.
cheats-unsave = Remover dos salvos
cheats-reset = Resetar
cheats-reset-all = Resetar tudo
cheats-clear-saved = Limpar salvos
cheats-menu = Opções da lista
cheats-menu-categories = Categorias
cheats-menu-keyboard = Teclado
cheats-menu-numpad = Mover teclas do numpad para Alt + números
cheats-numpad-moved = { $count ->
    [one] { $count } tecla movida do numpad
   *[other] { $count } teclas movidas do numpad
}
cheats-menu-reset-hotkeys = Redefinir atalhos
cheats-menu-reset-filters = Mostrar todas as categorias
cheats-reset-hotkeys-ask = Todas as teclas que você definiu para { $name } voltam para o padrão do trainer.
cheats-menu-unset-hotkeys = Remover todos os atalhos
cheats-unset-hotkeys-ask = Nenhuma tecla de { $name } fica vinculada, nem as do próprio trainer.
cheats-collection-empty = Vazia: clique com o botão direito em um mod para adicioná-lo ou pressione Editar
cheats-edit = Editar
cheats-delete = Excluir
cheats-name-field = nome
cheats-cancel = Cancelar
cheats-name = Nome
cheats-icon = Ícone
cheats-color = Cor
cheats-look = Cor e ícone
cheats-create = Criar
cheats-collect-live = { $count ->
    [one] Adicionar o mod ativo
   *[other] Adicionar os { $count } mods ativos
}
cheats-collection-with = { $count ->
    [0] Com { $count } mods
    [one] Com { $count } mod
   *[other] Com { $count } mods
}
cheats-edited = { $count ->
    [0] { $count } mods · sem alterar o jogo
    [one] { $count } mod · sem alterar o jogo
   *[other] { $count } mods · sem alterar o jogo
}
cheats-take = Pegar do jogo
cheats-take-tip = Os mods ativos agora, com seus valores
cheats-done = Concluir
cheats-only-shown = só exibido
cheats-activate = Ativar
cheats-turn-off = Desativar
cheats-start-first = Inicie o jogo primeiro
cheats-delete-collection = Excluir coleção
cheats-delete-collection-ask = Excluir { $name }? Os mods dela continuam como estão.
cheats-collections = Coleções
cheats-several = { $name } ({ $count })
cheats-leave = Remover de { $name }
cheats-new-collection = Nova coleção
cheats-new-collection-of = Nova coleção…
cheats-pin = Fixar
cheats-unpin = Desafixar
cheats-waits = Ative { $name } primeiro
cheats-unsupported = Sem suporte
cheats-on = { $count ->
    [one] { $count } ativo
   *[other] { $count } ativos
}
cheats-unsupported-fold = { $count } sem suporte: { $kinds }
cheats-unsupported-count = { $count } sem suporte
cheats-table-title = Nenhuma tabela para { $game }
cheats-table-drop = ou solte um arquivo na janela
cheats-table-imported = importada em { $day }
cheats-table-work = { $count ->
    [one] { $count } funciona
   *[other] { $count } funcionam
}
cheats-table-wait = { $count ->
    [one] { $count } aguarda um script
   *[other] { $count } aguardam um script
}

## Hotkeys

hotkeys-press-keys = Tecle
hotkeys-off = Off
hotkeys-in-game = No jogo
hotkeys-global = Global
hotkeys-enabled = Atalhos
hotkeys-enabled-hint = ativa os atalhos do trainer durante a sessão
hotkeys-works-in = Onde usar
hotkeys-works-in-hint = no jogo: só quando o jogo está em primeiro plano
hotkeys-bind-hint = Esc cancela · Bksp padrão · Del remove
hotkeys-bind-hint-required = Esc cancela · Bksp padrão
hotkeys-clash-tip = Também aciona: { $names } · Clique direito para corrigir
hotkeys-conflict = Atalhos: conflito
hotkeys-special = Atalhos: bloquear ou segurar ativo
hotkeys-conflict-special = Atalhos: conflito · bloquear ou segurar ativo
hotkeys-menu = Atalho
hotkeys-change = Mudar teclas
hotkeys-unset = Remover
hotkeys-default = Padrão: { $keys }
hotkeys-none = nenhum
hotkeys-unset-other = Remover de { $name }
hotkeys-block = Não repassar ao jogo
hotkeys-blocked-tip = O jogo não recebe esta tecla
hotkeys-hold = Só enquanto segurar
hotkeys-held-tip = Ativo só enquanto segurar
hotkeys-blocked-held-tip = Ativo só enquanto segurar · O jogo não recebe esta tecla
hotkeys-app = Atalhos do app
hotkeys-app-hint = teclas do overlay e do mapa
hotkeys-group-pins = Marcadores no mapa
hotkeys-pin-here-hint = cria um marcador onde você está
hotkeys-pin-shot-hint = cria um marcador onde você está, com captura de tela
hotkeys-reset-app = Redefinir atalhos do app
hotkeys-reset-app-ask = Todos os atalhos do app voltam para o padrão.
hotkeys-unset-app = Remover atalhos do app
hotkeys-unset-app-ask = Nenhum atalho do app fica vinculado, exceto o do overlay.
hotkeys-button = Atalhos
hotkeys-set-to = Definir como { $value }
hotkeys-toggle-values = Alternar { $first } ↔ { $second }
hotkeys-second-value = Segundo valor
hotkeys-add-value = Adicionar tecla de valor
hotkeys-remove = Remover
hotkeys-bind-hint-value = Esc cancela · Del remove

## Trainer

trainer-none = Sem trainer
trainer-mods = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
trainer-from = Trainer de { $store }
trainer-version = v{ $version }
trainer-version-unknown = Versão desconhecida
trainer-not-installed = Não instalado
trainer-update-pending = Aguardando update
trainer-sessions = { $count ->
    [one] { $count } sessão
   *[other] { $count } sessões
}
trainer-played-min = { $count } min de jogo
# Optional selector: $count
trainer-played-hours = { $hours } h de jogo

## Run

run-conflict-title = Usar os dois trainers?
run-conflict-body = Mods que mudam a mesma coisa podem entrar em conflito. Ative só uma versão de cada mod.
run-incompatible = Estes motores não podem rodar juntos.
run-first-only = Inicie este trainer primeiro. Ele precisa abrir o jogo.
# run-needs-launch = This trainer needs to launch the game itself. That does not work on Linux.
run-switching = um motor está ligando ou desligando, tente de novo em instantes
run-preparing = Preparando o trainer
run-launching = Iniciando o jogo
run-waiting = Aguardando o jogo
# run-waiting-for = Waiting for { $exe }
# run-process-choose = Choose process
# run-process-auto = Auto
# run-process-running = Running
# run-process-none = No programs with a window
run-attaching = Carregando o trainer
run-stopping = Parando o trainer
run-stop = Parar
run-launch = Jogar + trainer
run-attach = Conectar
run-start-game = Iniciar jogo
run-start-first = Inicie o jogo e depois pressione Conectar
# run-quit-first = Quit Impulse, start the game, then open Impulse beside it
run-running = { $exe } está em execução
run-enter = Enter
run-session = Sessão
run-last-session = Última sessão
run-active = Ativos
run-hotkeys = Atalhos
run-idle = Trainer parado · inicie o jogo para usar os mods
run-unconfirmed-title = Jogo atualizado
run-unconfirmed-body = O trainer ainda não é compatível com esta versão do jogo. Alguns mods podem não funcionar até sair uma atualização do trainer. Jogar mesmo assim?
run-unconfirmed-skip = Sempre jogar
run-ask-cancel = Cancelar
run-unconfirmed-play = Jogar mesmo assim
run-unconfirmed-ask = Avisar quando o jogo atualizar
run-unconfirmed-ask-hint = perguntar antes de jogar quando a versão do jogo for mais nova que a suportada pelo trainer
run-elevate-title = O jogo roda como administrador
run-elevate-body = O Impulse também precisa rodar como administrador para se conectar a ele, incluindo os atalhos e o overlay.
run-elevate-restart = Reiniciar como administrador
run-rival-wait = Aguardando { $app } fechar
run-rival-close = Fechar { $app }
run-rival-elevated = { $app } está rodando como administrador: feche-o você mesmo e inicie de novo
run-unstopped = Os mods podem continuar ativos até o jogo reiniciar
run-ended = A sessão parou: { $why }

## Map

teleport-failed = Falha no teleporte: { $why }
map-failed-tag = [ Sem mapa ]
map-failed = Mapa indisponível
map-failed-body = Não foi possível carregar: { $why }.
map-title = Mapa
map-none = Sem mapa interativo para este jogo
map-link = Vincular mapa
map-unlink = Desvincular mapa
map-link-title = Vincular mapa
map-link-caption = Qual destes mapas é do seu jogo?
map-link-empty = Nenhum mapa encontrado com esse nome.
map-refresh = Atualizar
map-tour = Tour do mapa
map-data = Dados
map-download-media = Baixar mídia dos marcadores…
map-download-title = Mídia dos marcadores
map-download-region = Baixar esta região…
map-download-whole = Mapa inteiro
map-download-pictures = Prévias e originais
map-download-videos = Vídeos
map-download-cached = Em cache
map-download-missing = Indisponíveis: { $count }
map-download-budget = Disponível
map-download-estimate = Tamanho est.
map-download-unknown = Desconhecido
map-download-rate = Velocidade
map-download-eta = Tempo restante
map-download-parallel = Downloads simultâneos
map-download-volume = { $size } / ~{ $total }
map-download-speed = { $size }/s
map-download-seconds = ~{ $n } s
map-download-minutes = ~{ $n } min
map-download-hours = ~{ $n } h
map-download-empty = Nenhuma mídia de marcadores para baixar
map-download-progress = Arquivos: { $done } / { $total }
map-download-percent = { $percent }%
map-download-failed = Falha ao baixar: { $count }
map-download-full = Limite de download atingido. Confira o espaço do cache antes de retomar.
map-download-hint = Mantenha o mapa aberto. Você pode retomar depois.
map-import-from = Importar de { $source }
map-loading-tag = [ Carregando ]
map-loading = Carregando o mapa
map-loading-body = Os marcadores e as imagens do mapa ficam salvos neste PC depois do primeiro carregamento.
map-search = buscar local, grupo ou palavra
map-search-in = buscar aqui
map-search-key = Ctrl F
map-search-clear = Limpar busca
map-unfinished = O mapa ainda está em construção. Alguns marcadores podem mudar de lugar ou ainda não aparecer.
map-view = Ver
map-view-everything = Tudo
map-view-nothing = Nada
map-view-custom = Personalizado
map-view-count = { $view } ({ $count })
map-my-views = Minhas visualizações
map-view-save-current = Salvar atual como visualização…
map-view-rename = Renomear
map-view-delete = Excluir
map-view-changed = Você alterou esta visualização
map-view-reset = Redefinir
map-view-update = Atualizar
map-view-save-new = Salvar como nova…
map-view-show-only = Mostrar só este
map-view-show-all = Mostrar tudo
map-view-save = Salvar visualização
map-view-rename-title = Renomear visualização
map-view-name = Nome
map-view-cancel = Cancelar
map-view-keeps = O que ela guarda
map-view-groups = Grupos no mapa
map-view-found = Filtro de achados
map-view-all = Todos
map-view-none = Nenhum
map-view-some = { $names } ({ $shown } de { $all })
map-view-kept = Salva por mapa, neste PC.
map-found = Achado
map-found-count = Achados
map-found-in = Achados · { $group }
map-found-percent = · { $percent }%
map-mark-found = Marcar como achado
map-mark-all-found = Marcar todos como achados
map-clear-found = Limpar achados
map-bulk-mark = Marcar tudo em { $name } como achado?
map-bulk-clear = Limpar os achados de { $name }?
map-results-groups = Grupos
map-results-list = Locais
map-manage-groups = Mostrar grupos ocultos e vazios
map-results-only = Mostrar só grupos com resultados
map-unfound = Pendentes
map-back = Voltar a todos os grupos
map-on-map = No mapa
map-teleport = Teleportar
map-teleportable-only = Só teleportáveis
map-teleport-here = Teleportar aqui
map-teleport-height = Altura do teleporte
map-teleport-height-hint = Somada à altura do teleporte até os marcadores e pontos do mapa, em unidades do jogo
map-pin-here = Marcar aqui
map-pin-shot = Marcar aqui com foto
map-confirm-teleport = Confirmar teleporte
map-delete-pin = Excluir marcador
map-delete-pin-hint = Remove de Meus marcadores
map-confirm-delete = Confirmar exclusão
map-confirm-delete-hint = Pressione de novo para excluir de vez
map-add-pin = Adicionar meu marcador aqui
map-my-pin = Meu marcador
map-my-pins = Meus marcadores
# Optional selector: $count
map-pin-name = Meu marcador { $number }
map-name-field = nome deste marcador
map-note-field = anotação
map-no-pins = Clique com o botão direito no mapa para adicionar um.
map-group = Grupo
map-group-none = Sem grupo
map-group-pick = Escolher um grupo
map-group-search = Buscar um grupo
map-built-in = Integrados
map-my-map = Meu mapa
map-mine = Meu
map-group-new-in = Novo grupo em { $category }…
map-category-new = Nova categoria…
map-group-new = Novo grupo
map-group-name = Nome
map-group-category = Categoria
map-category-name = Nome da nova categoria
map-group-color = Cor
map-group-color-follows = Da categoria
map-group-cancel = Cancelar
map-group-save = Salvar grupo
map-icon = Ícone
map-icon-pick = Escolher um ícone
map-icon-search = Buscar um ícone
map-icon-default = Padrão
map-icon-upload = Enviar…
map-my-icons = Meus ícones
map-my-icon = Meu ícone
map-regions = Regiões
map-layer-regions = Regiões
# Optional selector: $count
map-places = { $count ->
    [0] { $places } locais
    [one] { $places } local
   *[other] { $places } locais
}
map-no-matches = Nada encontrado. Tente o nome de um grupo ou um termo mais curto.
map-empty-view = Nenhum local nesta visualização.
map-show-more = Mostrar mais { $count }
map-nearby = Próximos
map-copy = Copiar
map-copied = Copiado
map-hide-group = Ocultar o grupo { $group } no mapa
map-hide-group-hint = Use o olho em Grupos para mostrar grupos ocultos
map-this-pin = Este marcador
map-pin-hide = Ocultar este marcador
map-pin-hide-hint = Sai do mapa e das contagens
map-pin-unhide = Mostrar este marcador
map-pin-unhide-hint = Volta ao mapa e às contagens
map-pin-copy = Criar minha cópia
map-pin-copy-hint = Oculta o original e coloca sua cópia no grupo
map-add-media = Adicionar mídia
map-media-remove = Remover
map-hidden-pins = Marcadores ocultos
map-pin-drag = Alt + arrastar move
map-video = Vídeo
map-video-no-av1 = O Windows precisa de uma extensão gratuita para reproduzir vídeo AV1
map-video-get-av1 = Obter AV1 Video Extension
map-photo = Foto
map-layer-labels = Nomes no mapa
map-layer-clusters = Agrupar marcadores
map-layer-mini-clusters = Também no minimapa
map-layer-rises = Alturas próximas
map-axis-x = X
map-axis-y = Y
map-axis-z = Z
map-open = Abrir mapa
map-sidebar = Mostrar/ocultar barra lateral
map-media = Mídia
map-follow = Seguir jogador
map-zoom-in = Aproximar
map-zoom-out = Afastar
map-layers = Camadas
map-style = Estilo do mapa
map-show-on-map = Mostrar no mapa
map-player = Jogador
map-player-accent = Destaque do tema
map-player-size = Tamanho
map-player-small = Pequeno
map-player-medium = Médio
map-player-large = Grande
map-player-shape = Formato
map-player-crosshair = Mira
map-player-arrow = Seta
map-player-dot = Ponto
map-player-cone = Cone de direção
map-player-cone-off = Off
map-player-cone-short = Curto
map-player-cone-long = Longo
map-more = Mais
map-keys-game = Com o jogo em primeiro plano
map-pin-off = Inicie o jogo para marcar onde você está
map-follow-off = Inicie o jogo para seguir
map-teleport-off = Inicie o jogo para teleportar
map-teleport-no-height = O trainer ainda não informou sua altitude
map-this-spot = Este ponto
map-pin-name-new = Meu marcador { $number }
map-teleported = Teleportado
map-pin-deleted = Marcador excluído
map-imported = Importado
map-import-counts = Achados: { $found } · novos marcadores: { $added } · atualizados: { $updated }
map-import-failed = Não importado: { $why }
map-pack-export = Exportar pacote…
map-pack-import = Importar pacote…
map-pack-export-title = Exportar pacote
map-pack-import-title = Importar pacote
map-pack-name = Nome
map-pack-author = Autor
map-pack-description = Descrição
map-pack-holds = O que contém
map-pack-counts = Marcadores: { $pins } · grupos: { $groups } · categorias: { $categories } · ocultos: { $hidden }
map-pack-size = Tamanho aproximado: { $size }
map-pack-with-progress = Com meu progresso
map-pack-with-views = Com minhas visualizações ({ $count })
map-pack-views = Visualizações: { $count }
map-pack-take-progress = Com o progresso do pacote (achados só somam)
map-pack-save = Exportar…
map-pack-take = Importar
map-pack-restore = Restaurar
map-pack-cancel = Cancelar
map-pack-pick = Escolher um pacote
map-pack-file = Pacote de mapa
map-pack-saved = Pacote exportado
map-pack-not-saved = Não exportado: { $why }
map-pack-taken = Pacote importado
map-pack-restored = Meu mapa restaurado
map-pack-unreadable = Não é um pacote ou está corrompido
map-pack-by = Por { $author } · revisão { $revision }
map-pack-revision = Revisão { $revision }
map-pack-elsewhere = Este pacote é de { $map }: abra esse mapa para importá-lo.
map-pack-own = Seu próprio mapa: Meu mapa volta para esta versão.
map-pack-newer = Atualiza o que você já tem (revisão { $revision }).
map-pack-older = Mais antigo que o que você já tem (revisão { $revision }).
map-pack-same = Você já tem esta revisão.
map-pack-remove = Remover pacote
map-pack-remove-again = Pressione de novo para remover
map-pack-not-removed = Não removido: { $why }
map-pack-pin-copy-hint = Fica livre para editar; este continua no pacote
map-pin-show-anyway = Mostrar mesmo assim
map-pin-show-anyway-hint = Volta ao mapa, mesmo com um pacote ocultando
map-pin-hidden-by = Ocultado por { $who }
map-hidden-by-you = você
map-actions = Ações
map-group-new-here = Novo grupo aqui…
map-show-all = Mostrar todos
map-hide-all = Ocultar todos
map-group-show = Mostrar no mapa
map-group-hide = Ocultar no mapa
map-mark-unfound = Marcar como não achado
map-group-edit = Editar grupo…
map-group-edit-title = Editar grupo
map-group-delete = Excluir grupo…
map-group-delete-title = Excluir grupo
map-group-delete-ask = Excluir { $name }? Os marcadores continuam em Meus marcadores.
map-category-edit = Editar categoria…
map-category-new-title = Nova categoria
map-category-edit-title = Editar categoria
map-category-save = Salvar categoria
map-category-delete = Excluir categoria…
map-category-delete-title = Excluir categoria
map-category-delete-ask = Excluir { $name } e seus grupos? Os marcadores continuam em Meus marcadores.
map-pin-delete = Excluir marcador…
map-pin-delete-ask = Excluir { $name } de vez?
map-delete = Excluir
map-pack-turn-on = Ativar
map-pack-turn-off = Desativar
map-pack-remove-menu = Remover pacote…
map-pack-remove-ask = Remover { $name }? Suas marcações de achado nos marcadores continuam salvas.
map-pack-remove-yes = Remover
map-fold-all = Recolher tudo
map-unfold-all = Expandir tudo
map-new = Novo
map-list-which = Quais marcadores
map-list-all = Todos
map-list-from-packs = Dos pacotes
map-pack-details = Detalhes…
map-pack-compare = Comparar no mapa
map-compare-original = Original
map-compare-with-packs = Com pacotes
map-pack-changes = O que este pacote altera
map-pack-added = Adicionados
map-pack-hidden = Ocultados
map-pack-replaced = Substituídos pelas cópias dele
map-pack-files = Arquivos
map-pack-in-group = { $category } / { $group }
map-pack-groups-pins = { $groups ->
    [0] 0 grupos
    [one] 1 grupo
   *[other] { $groups } grupos
} · { $pins ->
    [0] 0 marcadores
    [one] 1 marcador
   *[other] { $pins } marcadores
}
map-pack-pins = { $count ->
    [0] 0 marcadores
    [one] 1 marcador
   *[other] { $count } marcadores
}
map-pack-files-count = { $icons ->
    [0] 0 ícones
    [one] 1 ícone
   *[other] { $icons } ícones
} · { $media ->
    [0] 0 arquivos de mídia
    [one] 1 arquivo de mídia
   *[other] { $media } arquivos de mídia
}
map-with-key = { $name } ({ $key })
map-keys-map = No mapa
map-find = Buscar
map-sidebar-key = Ctrl B
map-follow-key = F
map-found-key = M
map-teleport-key = T
map-media-turn = Trocar mídia
map-media-turn-key = Shift ← →
map-turn = Girar o mapa
map-turn-key = Q E · Ctrl ou arrastar com a roda
map-north = Norte para cima
map-north-key = N
map-route-track = Rastrear este marcador
map-route-track-key = R
map-route-stop-tracking = Parar rastreio
map-route-next = Próximo pendente
map-route-nearest = Rastrear pendente mais próximo
map-sort = Ordenar
map-sort-default = Padrão
map-sort-nearest = Mais próximos
map-route-stop = Parar
map-route-off = Inicie o jogo para rastrear.
map-route-waiting = Aguardando sua posição
map-side-n = N
map-side-ne = NE
map-side-e = L
map-side-se = SE
map-side-s = S
map-side-sw = SO
map-side-w = O
map-side-nw = NO

## Overlay

overlay-dock-mods = Mods
overlay-dock-map = Mapa
overlay-dock-session = Sessão
overlay-dock-minimap = Minimapa
overlay-dock-nearby = Por perto
overlay-dock-toasts = Notificações
overlay-dock-full = Tela cheia
overlay-dock-restore = Sair da tela cheia
overlay-nearby-sample-name = Marcador de exemplo
overlay-nearby-sample-group = Grupo dele
overlay-nearby-sample-note = A descrição do marcador aparece aqui, em até duas linhas.
overlay-nearby-picture = Mostrar imagem
overlay-nearby-description = Mostrar descrição
overlay-nearby-hotkey = Mostrar atalhos
overlay-nearby-hide-after = Ocultar aviso após
overlay-nearby-never = Nunca
overlay-nearby-seconds = { $n } s
overlay-nearby-radius = Raio
overlay-nearby-metres = ~{ $n } m
overlay-minimap-tag = [ Minimapa ]
overlay-no-live-map = Sem rastreio
overlay-no-live-map-hint = O minimapa só acompanha a posição do jogador se houver um mapa para o jogo e um trainer ativo que leia essa posição.
overlay-ready = Overlay pronto
overlay-ready-open = Pressione para abrir
overlay-found-detail = { $group }, { $name }
overlay-pin-saved = Marcador salvo
overlay-toasts-show-for = Mostrar por
overlay-toasts-sample-map = Mapa de exemplo
overlay-mods-numbers = Mostrar números
overlay-mods-hotkeys = Mostrar atalhos
overlay-mode = Modo
overlay-mode-hint = no jogo, a sobreposição é desenhada dentro da imagem do jogo quando o jogo permite, e o jogo mantém o foco
overlay-mode-over = Sobre o jogo
overlay-mode-in-game = No jogo
overlay-unavailable = Overlay no jogo indisponível
overlay-unavailable-body = Parece que o overlay no jogo não funciona neste jogo pelo Proton. Use o painel remoto no celular ou no navegador do overlay da Steam (Shift+Tab).
overlay-unavailable-off = Desativar overlay neste jogo
overlay-unavailable-ok = OK
overlay-hotkey = Atalho
overlay-hotkey-hint = combine uma tecla com Ctrl, Shift, Alt ou Win; use um atalho que não esteja em uso em outros apps ou mods; só funciona com o jogo em primeiro plano
overlay-minimap-hotkey = Atalho do minimapa
overlay-minimap-hotkey-hint = mostra ou oculta o minimapa; só funciona com o jogo em primeiro plano
overlay-zoom-in-hotkey = Aproximar minimapa
overlay-zoom-in-hotkey-hint = aproxima o minimapa; só funciona com o jogo em primeiro plano
overlay-zoom-out-hotkey = Afastar minimapa
overlay-zoom-out-hotkey-hint = afasta o minimapa; só funciona com o jogo em primeiro plano
overlay-mark-nearby-hotkey = Marcar por perto como achado
overlay-mark-nearby-hotkey-hint = marca como achado o marcador exibido em Por perto
overlay-show-nearby-hotkey = Mostrar por perto no mapa
overlay-show-nearby-hotkey-hint = abre o mapa do overlay no marcador de Por perto
overlay-teleport-nearby-hotkey = Teleportar para marcador por perto
overlay-teleport-nearby-hotkey-hint = leva você até o marcador de Por perto quando o trainer permite
overlay-teleport-back-hotkey = Teleportar de volta
overlay-teleport-back-hotkey-hint = leva você de volta para onde estava antes do último teleporte
overlay-track-next-hotkey = Rastrear próximo pendente
overlay-track-next-hotkey-hint = rastreia o pendente mais próximo e passa para o seguinte a cada toque
overlay-dock-tracking = Rastreio
overlay-tracking-sample = Pressione Rastrear em um marcador para acompanhá-lo aqui
overlay-teleported-back = Onde você estava
overlay-back = Voltar
overlay-settings = Configurações do overlay
overlay-heading-up = Minimapa gira com você
overlay-minimap-nearby = Destacar o marcador por perto
overlay-exclusive-title = Tela cheia exclusiva
overlay-exclusive-body = Em tela cheia exclusiva, o overlay pode não aparecer e o jogo pode acabar minimizado. Para evitar isso, escolha Janela sem bordas nas configurações de vídeo do jogo.
overlay-exclusive-chip = Tela cheia exclusiva: use janela sem bordas
overlay-exclusive-skip = Não mostrar mais
overlay-exclusive-ok = OK
overlay-exclusive-ask-hint = perguntar quando o overlay abre sobre um jogo em tela cheia exclusiva

## Settings

settings = Configurações
settings-find = Buscar configurações
settings-find-none = Nenhuma configuração encontrada
settings-appearance = Aparência
settings-sources = Fontes
settings-overlay = Overlay
settings-hotkeys = Atalhos
settings-app = App
settings-resources = Recursos
settings-sync = Sincronização
settings-plugins = Plugins
settings-about = Sobre
sources-engines = Motores
sources-folders = Pastas
sources-off-kept = Desativar um motor o remove de todos os jogos. O que você criou com ele continua guardado para quando voltar.
sources-last-on = Um motor precisa ficar ativo
sources-held = Pare a sessão primeiro
accent = Destaque
accent-hint = Destaca seleções e controles ativos
sidebar = Barra lateral
sidebar-hint = o que aparece antes do nome do jogo
sidebar-number = Número
sidebar-thumbnail = Miniatura
badges = Selos
badges-hint = Trainers do jogo quando os dois motores estão ativos
badges-text = Texto
badges-dots = Pontos
badges-hidden = Ocultos
panels = Painéis
panels-hint = posição do mapa e da sessão em relação aos mods
panels-top = Acima
panels-side = Ao lado
banner = Banner do jogo
banner-hint = a arte do jogo atrás do título
language = Idioma
language-hint = idioma da interface do Impulse
language-system = Sistema
language-option = { $name } ({ $percent }%)
language-override = Substituído
language-folder = Abrir pasta
language-folder-tip = Abrir a pasta locales dos arquivos de tradução
language-export = Exportar
language-export-tip = Cria o arquivo deste idioma para traduzir o que falta, sem sobrescrever
language-reload = Recarregar
language-reload-tip = Recarregar os arquivos de tradução do disco
close-to-tray = Ocultar ao fechar
close-to-tray-hint = fechar a janela só oculta o Impulse; para sair, use o ícone perto do relógio
hide-from-capture = Ocultar na captura
hide-from-capture-hint = capturas de tela, gravações e transmissões não mostram a janela do Impulse
hide-from-capture-inside = oculta só a janela: o overlay no jogo continua aparecendo na captura
proxy = Proxy
proxy-hint = para downloads, atualizações e Drive; vazio usa o do sistema
proxy-placeholder = host:porta
proxy-refused = Endereço de proxy inválido: o último continua em uso
folder-path = caminho da pasta
folder-select = Selecione a pasta
folder-choices = Pastas encontradas
settings-sounds = Sons
sounds-toggle-on = Ligado
sounds-toggle-on-hint = um som que fica mais agudo ao ativar um mod
sounds-toggle-off = Desligado
sounds-toggle-off-hint = um som que fica mais grave ao desativar um mod
sounds-slider = Sliders
sounds-slider-hint = um clique a cada passo, que se repete ao arrastar
sounds-number = Números
sounds-number-hint = um clique quando o valor muda
sounds-button = Botões
sounds-button-hint = um clique ao acionar um mod pelo botão
sounds-selection = Opções
sounds-selection-hint = um som ao trocar de opção
sounds-rejected = Mod não aplicado
sounds-rejected-hint = um tom quando o trainer recusa uma alteração
sounds-listen = Ouvir
sounds-choose = Usar outro som (.wav)
sounds-reset = Voltar ao som padrão
sounds-refused = o arquivo não é WAV ou passa de 1 MB
sounds-prompt = Selecione um arquivo WAV

## Look

look-preset = Predefinições
look-preset-hint = Carregar ou salvar um visual
look-preset-default = Padrão
look-preset-oled = Padrão-OLED
look-preset-web = Web
look-preset-winter = Ano-Novo
look-name = Nome
look-save = Salvar
look-rename = Renomear
look-delete = Excluir
look-refused-name = Dê um nome
look-refused-full = Muitos visuais salvos: exclua um
look-refused-big = Grande demais para salvar
look-accent-auto = Auto
look-mode = Modo
look-mode-hint = Escuro ou claro
look-mode-dark = Escuro
look-mode-light = Claro
look-style = Estilo
look-style-hint = Suave, ou maiúsculas e molduras estilo HUD
look-style-soft = Suave
look-style-hud = HUD
look-surface = Superfície
look-surface-hint = Como os painéis ficam sobre a página
look-surface-flat = Plana
look-surface-subtle = Sutil
look-surface-glass = Vidro
look-stage = Fundo
look-stage-hint = O que fica atrás de tudo
look-stage-plain = Liso
look-stage-clean = Limpo
look-stage-noisy = Granulado
look-stage-grid = Grade
look-stage-image = Imagem
look-stage-video = Vídeo
look-stage-snow = Neve
look-media = Arquivo
look-media-none = Nenhum arquivo
look-media-choose = Escolher arquivo
look-blur = Desfoque
look-blur-hint = Sobre a imagem, em px
look-fps = FPS máximo
look-fps-hint = Quadros por segundo que o vídeo desenha
look-dim = Escurecimento
look-dim-hint = Quanto a cor da página cobre o fundo
look-density = Densidade
look-density-hint = Espaço ocupado por cada controle
look-density-compact = Compacta
look-density-comfortable = Confortável
look-density-spacious = Espaçosa
look-motion = Movimento
look-motion-hint = Quanto a interface se move
look-motion-none = Nenhum
look-motion-reduced = Reduzido
look-motion-full = Completo
look-smooth = Rolagem suave
look-smooth-hint = Deslize da roda do mouse no movimento Completo (0 = desativado)
look-theme = Tema
look-layout = Layout
look-color = Cor
look-details = Detalhes
look-advanced = Avançado
look-lightness = Luminosidade do destaque
look-lightness-hint = Quão clara é a cor escolhida
look-chroma = Croma do destaque
look-chroma-hint = Quão viva é a cor
look-hue = Matiz do destaque
look-hue-hint = Posição no círculo cromático
look-contrast = Contraste
look-contrast-hint = Intensidade de destaque dos textos e bordas
look-ground = Base
look-ground-hint = Luminosidade da página
look-lift = Elevação
look-lift-hint = Quanto os painéis se destacam da página
look-pop-lift = Elevação de menus
look-pop-lift-hint = O mesmo para menus e caixas de diálogo
look-tint = Tonalidade
look-tint-hint = Quanto do destaque aparece nos cinzas
look-veil = Véu
look-veil-hint = Cor própria sobre o que está atrás
look-frost = Fosco
look-frost-hint = Desfoque atrás do painel, em px
look-pop-veil = Véu de menus
look-pop-veil-hint = O mesmo para menus e caixas de diálogo
look-pop-frost = Fosco de menus
look-pop-frost-hint = E o desfoque deles
look-lens = Lente
look-lens-hint = Quanto a borda distorce o que está atrás
look-radius = Arredondamento
look-radius-hint = Raio dos cantos arredondados, em px
look-text = Tamanho do texto
look-text-hint = Texto principal, em px
look-nose = Seta
look-nose-hint = Faz o menu apontar para o alvo
look-font = Fonte da interface
look-mono = Fonte monoespaçada
look-font-default = Padrão
look-font-list = Fontes instaladas
look-colors = Cores
look-colors-hint = #RRGGBB, vazio para derivar
look-color-page = Página
look-color-text = Texto
look-color-success = Sucesso
look-color-warning = Aviso
look-color-danger = Perigo
look-color-info = Info
look-color-unset = Derivada
look-file = Arquivo do tema
look-file-hint = O visual em JSON
look-copy = Copiar JSON
look-paste = Colar JSON
look-reset = Redefinir

## Remote

remote = Painel remoto
remote-open = Painel remoto: controlar o Impulse pelo celular
remote-switch = Acesso pelo celular
remote-hint = permite controlar o Impulse pelo celular na mesma rede
remote-map-media = Compartilhar fotos do mapa
remote-map-media-hint = permite que dispositivos pareados vejam fotos de marcadores pessoais e de pacotes
remote-address = Endereço
remote-address-hint = escaneie o QR Code com a câmera do celular; vale para um pareamento e muda a cada cinco minutos
remote-copy-link = copiar link de pareamento
remote-failed = nenhum endereço de rede disponível para o painel
remote-network = Rede
remote-network-hint = a mesma rede em que o celular está
remote-network-auto = Automática
remote-network-auto-on = Automática ({ $network })
remote-network-adapter = { $adapter } · { $address }
remote-network-lost = Fora deste PC no momento
remote-network-lost-on = Fora deste PC no momento: usando { $network }
remote-devices = Dispositivos
remote-devices-hint = celulares e navegadores pareados; remover o acesso desconecta o dispositivo na hora
remote-no-devices = nenhum dispositivo pareado
remote-device = dispositivo { $number }
# $client: the app or browser it paired through, by its own name (Chrome, Impulse).
remote-device-via = { $client } · dispositivo { $number }
remote-unknown-device = Navegador
remote-revoke = Remover
remote-trust = A conexão usa HTTP sem criptografia. Quem está na mesma rede pode ver o tráfego. Use só em redes confiáveis.
remote-blocked = O Firewall do Windows bloqueia celulares
remote-blocked-body = Libere o Impulse em redes privadas: o Windows vai pedir permissão de administrador.
remote-allow = Liberar no firewall
remote-allowing = Aguardando o Windows
remote-allow-failed = A regra do firewall não foi adicionada: veja o log.
remote-public = Esta rede é Pública
remote-public-body = O Windows bloqueia celulares em rede Pública: mude para Privada se você confia nela.
remote-network-settings = Configurações de rede
remote-app = Impulse para Android
remote-app-body = Escaneia o código e mantém a tela ligada
remote-app-get = Baixar app
remote-tips = Se o celular não conectar
remote-tip-network = Conecte o celular à mesma rede do PC, sem usar dados móveis, Wi-Fi de convidados ou VPN.
remote-tip-firewall = O Firewall do Windows pode bloquear o Impulse sem avisar, principalmente em redes públicas. Mude o perfil para uma rede privada ou libere o Impulse em Segurança do Windows > Firewall e proteção de rede > Permitir um aplicativo pelo firewall.
remote-tip-isolation = Alguns roteadores impedem que os dispositivos do Wi-Fi se comuniquem. Desative o isolamento de AP ou de cliente no roteador, ou tente outra rede.
remote-tip-tailscale = Com o Tailscale nos dois dispositivos, escolha o endereço dele em Rede.
remote-note-changed = A lista mudou. Tente de novo.
remote-note-not-live = Inicie o jogo primeiro.
remote-note-busy = Já tem uma sessão em andamento ou a lista de mods ainda não carregou.
remote-start-busy = Já tem outra sessão em andamento.
remote-start-not-installed = Não está instalado neste PC.
remote-start-no-trainer = O trainer ainda não carregou.
remote-start-not-running = Inicie o jogo no PC primeiro.
remote-run-ended = A sessão parou: { $why }. Os mods podem continuar ativos até o jogo reiniciar.

## Plugins

plugins-install = Instalar
plugins-install-hint = selecione uma pasta ou um .zip com um manifest.json e confirme as permissões
plugins-folder = Pasta
plugins-zip = ZIP
plugins-pick-folder = Selecione a pasta do plugin
plugins-pick-zip = Selecione o .zip do plugin
plugins-none = nenhum plugin instalado
plugins-approve-title = Instalar { $name } { $version }?
plugins-replaces = substitui a versão { $version }
plugins-hosts = Acessa
plugins-links = Abre links em
plugins-no-hosts = nenhum
plugins-new = Novo
plugins-sandbox = O plugin roda isolado e só pode acessar os endereços da lista. Instale apenas plugins confiáveis.
plugins-approve = Aprovar
plugins-cancel = Cancelar
plugins-version = versão { $version } · { $size } em disco
plugins-remove = Remover
plugins-value = valor

## Resources

media-pictures = Imagens
media-pictures-hint = artes dos jogos e imagens dos marcadores
media-tiles = Imagens do mapa
media-tiles-hint = imagens de fundo dos mapas já abertos
media-videos = Vídeos
media-videos-hint = vídeos dos marcadores
resources-reading = Calculando uso...
resources-in-use = Em uso
resources-in-use-hint = tudo o que o Impulse guarda neste PC
resources-clear = Limpar
resources-on-restart = Ao reiniciar
resources-clears-on-restart = Limpeza ao reiniciar
resources-clear-caches = Limpar todos os caches
resources-clear-caches-hint = mantém os dados listados abaixo
resources-clear-all = Limpar tudo
resources-limit = Limite de mídia
resources-limit-hint = ao passar do limite, o Impulse apaga as mídias que estão há mais tempo sem uso
resources-limit-500m = 500 MB
resources-limit-1g = 1 GB
resources-limit-2g = 2 GB
resources-limit-5g = 5 GB
resources-limit-10g = 10 GB
resources-limit-none = Nenhum
resources-kept = Preservados
resources-progress = Progresso nos mapas
resources-progress-hint = marcadores já encontrados e marcadores pessoais
resources-synced = sincronizado
resources-hotkeys = Atalhos
resources-hotkeys-hint = combinações de teclas configuradas
resources-logs = Logs
resources-logs-hint = até dois arquivos, disponíveis na tela de log
resources-reset = Redefinir
resources-reset-title = Redefinir atalhos
resources-reset-ask = Todas as teclas que você definiu voltam para o padrão do trainer.
resources-data-folder = Pasta de dados
resources-open = Abrir
resources-map-delete = Excluir
resources-map-shown = Na tela
resources-delete-title = Excluir os dados deste mapa?
resources-delete-ask = { $name }: o que você achou, seus marcadores, grupos e pacotes serão excluídos deste PC.
resources-unused = Imagens e clipes sem uso
resources-unused-hint = nenhum marcador aponta para eles
resources-clean-up = Limpar
resources-bytes = { $size } B
resources-kilobytes = { $size } KB
resources-megabytes = { $size } MB
resources-gigabytes = { $size } GB
resources-terabytes = { $size } TB

## Log

log-title = Log
log-error = Erro
log-warn = Aviso
log-info = Info
log-debug = Debug
log-filter = filtrar log
log-follow = Seguir
log-copy-all = Copiar tudo
log-copy = Copiar { $count }
log-copied = Copiado
log-clear = Limpar
log-folder = Pasta
log-detail-empty = Clique em uma linha para ler e selecionar o log completo

## About

about-version = Versão { $version }
about-tagline = Gratuito e de código aberto
about-intro = O Impulse é feito por uma pessoa só, no tempo livre. É gratuito e de código aberto. Uma estrela, um relato de bug ou um café ajudam a manter o projeto vivo.
about-github = GitHub
about-github-hint = leia o código, acompanhe as versões e deixe uma estrela para mais gente encontrar
about-star = Estrela
about-discord = Discord
about-discord-hint = tire dúvidas, peça um jogo ou um recurso e converse com outros usuários
about-join = Entrar
about-bug = Achou um bug?
about-bug-hint = abra uma issue com o que aconteceu e o que você esperava; o Log da barra de status ajuda
about-report = Reportar
about-support = Apoiar o Impulse
about-support-hint = gratuito e de código aberto; um café paga o tempo de cada atualização
about-coffee = Pagar um café
about-contact = Contato
about-contact-hint = para qualquer outro assunto ou algo privado: { $address }
about-email = E-mail
alpha = Alpha
plugins-alpha-hint = os plugins são experimentais; o formato pode mudar e um plugin pode parar de funcionar após uma atualização

## Updates

update-title = Atualizações
update-state-idle = versão { $version }
update-state-current = você está na versão mais recente, { $version }
update-state-checking = procurando atualizações...
update-state-available = a versão { $version } está disponível
update-state-available-unreached = a versão { $version } está disponível, mas não foi possível acessar a lista de versões
update-state-downloading = baixando a { $version }...
update-state-ready = a { $version } está pronta: reinicie o Impulse para instalá-la
update-check-failed = não foi possível acessar a lista de versões
update-install-failed = não foi possível instalar a atualização
update-check = Verificar
update-changelog = Novidades
update-channel = Canal de atualização
update-channel-hint = as pré-versões chegam antes e podem ser instáveis; voltar para o estável nunca instala uma versão anterior
update-channel-stable = Estável
update-channel-pre = Pré-versão
update-auto = Procurar atualizações
update-auto-hint = ao iniciar e a cada poucas horas; só a lista de versões é pedida, nada sobre você é enviado
update-title-available = Atualização disponível
update-title-new = Novidades da { $version }
update-from-to = da { $current } para a { $latest }
update-later = Depois
update-restart = Reiniciar agora
update-close = Fechar
update-busy = um trainer está em execução: a atualização é instalada quando você fechar o Impulse
update-no-notes = sem notas da versão
update-chip-available = Atualizar { $version }
update-chip-downloading = Baixando...
update-ask-title = Reiniciar e atualizar para { $version }?
update-ask = Caso contrário, ela é instalada quando você fechar o Impulse.
update-changelog-hint = o que mudou em cada versão
update-open = Abrir

## Help

help = Ajuda
help-filter = buscar na ajuda
help-tour = Tour
help-start = Iniciar
help-no-match = Nada encontrado: pergunte no Discord
tour-next = Próximo
tour-done = Concluir
tour-back = Voltar
tour-skip = Pular etapa
tour-exit = Encerrar tour
tour-missing = Não está na tela: pule esta etapa ou encerre o tour.
tour-onboarding-title = Primeiros passos
tour-onboarding-keywords = começar início básico visão geral onde tour boas-vindas
tour-onboarding-search = Encontre aqui qualquer jogo com trainer, ou pressione Ctrl K em qualquer tela.
tour-onboarding-search-own = Encontre seus jogos aqui, ou pressione Ctrl K em qualquer tela.
tour-onboarding-add = Algum jogo faltando na lista? Adicione aqui pelo executável dele.
tour-onboarding-links = Entre no nosso Discord para acompanhar as novidades, relate bugs no GitHub ou apoie o Impulse como patrocinador.
tour-onboarding-log = Algo deu errado? O log aqui mostra o motivo. Anexe-o ao abrir uma issue.
tour-onboarding-hotkey = Clique em uma tecla para defini-la. O ícone de teclado abre mais atalhos.
tour-onboarding-hotkeys = Os atalhos funcionam com o jogo aberto. Clique com o botão direito em uma tecla para ver as opções.
tour-onboarding-settings = Abra as Configurações para ajustar overlay, atalhos, sons, idioma e visual do Impulse.
tour-onboarding-remote = Controle os mods pelo celular ou pelo navegador no overlay da Steam.
tour-onboarding-help = Precisa de ajuda? Os tours e respostas ficam aqui, e F1 também abre esta tela.
tour-map-title = O mapa
tour-map-view = Escolha aqui o que o mapa mostra, ou salve os filtros escolhidos como uma visualização para voltar a eles em um clique. Os pacotes também podem trazer visualizações próprias.
tour-map-menus = Clique com o botão direito em uma linha para mostrar só esse grupo, marcar todos os marcadores dele como achados ou editar um grupo que você criou. Clique com o botão direito no mapa para adicionar seu marcador ali, ou teleportar até lá quando o trainer permitir.
tour-map-layers = Mude o estilo do mapa e escolha o que ele exibe.
tour-map-more = Este menu reúne marcadores na sua posição, pacotes e as teclas do mapa. Abra para continuar.
tour-map-pin-here = Com o jogo rodando, marque onde você está, com foto se quiser. Os dois têm atalhos que também funcionam dentro do jogo.
tour-map-packs = O mapa está desatualizado ou faltando detalhes? Um pacote de outro jogador adiciona os marcadores dele, oculta os que sumiram do jogo e move os que mudaram de lugar. Importe um aqui ou exporte o seu para compartilhar. Você pode desativar um pacote a qualquer momento, e seus próprios marcadores continuam iguais.
tour-map-again = Você pode refazer este tour aqui a qualquer momento.
answer-missing-game-title = Meu jogo não está na lista
answer-missing-game-body = O Impulse lista os jogos que seus launchers conhecem. Para um jogo instalado em outro lugar, clique em + Jogo e escolha o executável dele.
answer-missing-game-keywords = não encontrado faltando lista adicionar exe executável detectar instalado
answer-hotkeys-title = Os atalhos não funcionam
answer-hotkeys-body = Os atalhos só funcionam com o trainer rodando. Em Configurações, Atalhos: confira se estão ativados; No jogo só funciona com o jogo em primeiro plano.
answer-hotkeys-keywords = atalhos teclas teclado não funciona
answer-overlay-title = O overlay não aparece
answer-overlay-body = Em tela cheia exclusiva, o overlay pode não aparecer: mude o jogo para janela sem bordas. As opções do jogo (⋯) alternam o overlay entre no jogo e sobre o jogo.
answer-overlay-keywords = overlay hud não aparece invisível tela cheia exclusiva janela sem bordas

## Wand

wand-store-maps = Mapas
wand-store-maps-hint = marcadores, regiões e ícones
wand-store-catalog = Catálogo
wand-store-catalog-hint = jogos e nome da conta
wand-store-trainers = Trainers
wand-store-trainers-hint = listas de mods
wand-store-trainer-files = DLLs dos trainers
wand-store-trainer-files-hint = DLLs dos trainers baixadas da CDN
wand-store-browser = Navegador
wand-store-browser-hint = cache do WebView2
wand-engine = Trainers do Wand
wand-mod-broken = Este mod está marcado como quebrado neste trainer.
wand-engine-hint = Trainers do catálogo do Wand, executados pelo runtime do Wand. Precisa da sua conta Wand e dos componentes dele.
wand-engine-tag = Wand
wand-engine-about = Trainers do catálogo do Wand para milhares de jogos, com notas de versão, verificação da compilação do jogo, mapas com sua posição e overlay no jogo.
wand-engine-needs-account = sua conta do Wand
wand-engine-needs-parts = os componentes do Wand, baixados ao clicar em Baixar
wand-folder = Pasta do Wand
wand-folder-hint = onde ficam os arquivos dos trainers
wand-folder-empty = esta pasta não tem arquivos de trainer do Wand
wand-folder-unset = os arquivos de trainer do Wand estão faltando
wand-part-files = Arquivos de trainer
wand-part-files-site = Instale o Wand pelo site oficial e faça login lá (recomendado)
wand-part-files-about = Arquivos do Wand que rodam os trainers, cerca de 70 MB
wand-part-browser = WebView2 Runtime
wand-part-browser-about = Navegador da Microsoft usado para fazer login, cerca de 300 MB
tables-name = Tabelas de cheat
tables-kind = Tabela do Cheat Engine
tables-kind-about = Uma tabela é um arquivo .CT compartilhado por jogadores. Seu próprio Cheat Engine a executa em segundo plano; pode não servir em todas as versões do jogo.
tables-kind-off = Desativar restaura o código do jogo, não os valores que um mod escreveu
tables-engine = Tabelas CE
tables-engine-hint = Tabelas que você importa ou que vêm de plugins, executadas em segundo plano pelo seu próprio Cheat Engine. Precisa do Cheat Engine instalado.
tables-engine-tag = CE
tables-engine-about = Tabelas compartilhadas por jogadores (arquivos .CT) para jogos sem suporte no catálogo, ou trainers melhores. Seu próprio Cheat Engine as executa em segundo plano.
tables-engine-needs-install = Cheat Engine, instalado por você
tables-engine-needs-tables = tabelas que você baixa, ou um plugin que as traga
tables-folder = Pasta do Cheat Engine
tables-folder-hint = de onde o Cheat Engine das tabelas é copiado
tables-folder-empty = nenhum Cheat Engine nesta pasta
tables-folder-ours = esta é a cópia do próprio Impulse; escolha a instalação do Cheat Engine
tables-folder-old = o Cheat Engine { $version } é antigo demais, as tabelas precisam da { $oldest } ou mais recente
tables-part-about = executa tabelas de cheat, cerca de 90 MB
tables-part-site = Baixe no site do criador
tables-read-failed = O Cheat Engine não conseguiu ler esta tabela
tables-start-failed = O Cheat Engine não iniciou
tables-get-changed = o instalador baixado não é o do Cheat Engine que o Impulse conhece
tables-get-unfinished = o instalador do Cheat Engine não terminou
tables-not-a-table = não é uma tabela do Cheat Engine
tables-step-checked = Arquivo verificado
tables-step-checked-detail = uma tabela do Cheat Engine, { $count ->
    [0] 0 registros
    [one] 1 registro
   *[other] { $count } registros
}
tables-step-copying = Copiando o Cheat Engine para o Impulse
tables-step-copying-detail = uma vez só, na primeira utilização
tables-step-reading = Lendo a tabela
tables-step-reading-detail = cerca de um segundo
tables-taken = Este arquivo já é a tabela { $name }
tables-changed = Esta tabela mudou depois que o arquivo foi verificado
tables-ce-closed = O Cheat Engine fechou
tables-set-refused = A tabela pode não servir para esta versão do jogo
tables-unreached = Ainda não alcançado: continue jogando e tente de novo
tables-text-long = { $count ->
    [one] No máximo 1 caractere
   *[other] No máximo { $count } caracteres
}
tables-bytes-long = { $count ->
    [one] No máximo 1 byte
   *[other] No máximo { $count } bytes
}
tables-bytes-bad = Bytes hex, como 90 90 ??
tables-ungrouped = Geral
tables-freeze = Congelar
tables-unsupported-lua = Lua
tables-unsupported-other = outro tipo
tables-lua-about = { $count ->
    [one] Um registro de { $name } executa Lua
   *[other] { $count } registros de { $name } executam Lua
}. Lua pode fazer qualquer coisa neste PC que você possa fazer. Só confie nesta tabela se confiar na origem dela.
tables-lua-about-start = { $count ->
    [0] { $name } executa Lua ao iniciar
    [one] { $name } executa Lua ao iniciar, e um registro também
   *[other] { $name } executa Lua ao iniciar, e { $count } registros também
}. Lua pode fazer qualquer coisa neste PC que você possa fazer. Só confie nesta tabela se confiar na origem dela.
tables-trust-changed = Esta tabela mudou enquanto isso
wand-files-unsigned = um arquivo baixado não tem assinatura da WeMod
wand-browser-unfinished = o instalador do WebView2 não terminou
wand-category-challenge = Mods de desafio
wand-category-enemies = Inimigos
wand-category-game = Jogo
wand-category-inventory = Inventário
wand-category-physics = Física
wand-category-player = Jogador
wand-category-stats = Atributos
wand-category-teleport = Teleporte
wand-category-vehicles = Veículos
wand-category-weapons = Armas
wand-signed-out = sua sessão do Wand expirou: faça login de novo
wand-not-installed = você não fez login no Wand
wand-login-refused = e-mail, nome de usuário ou senha incorretos
wand-login-unchecked = a verificação de segurança não foi aceita, tente de novo
wand-login-unfinished = a verificação de segurança não foi concluída, tente de novo
wand-form-google = Uma conta criada com o Google ainda não tem senha: redefina para criar uma.
wand-form-wine = Ou copie %APPDATA%\wemod de um PC Windows com login no Wand para ~/.local/share/impulse/Roaming/wemod e abra de novo.
wand-probe-failed = o teste de conexão com o Wand também falhou. Verifique sua conexão e as configurações de VPN ou proxy
wand-probe-ok = o teste de conexão com o Wand funcionou, mas a solicitação à API falhou por um motivo desconhecido
wand-proxy-missing = a pasta do Wand não tem o GameLauncher.exe, atualize o Wand ou defina a pasta atual dele
wand-proxy-failed = não foi possível preparar o jogo para iniciar sem o anti-cheat
wand-proxy-restart = o anti-cheat do jogo está em execução: feche o jogo e inicie-o com o trainer
wand-service-silent = o serviço do Wand não respondeu, atualize o Wand ou defina a pasta atual dele
wand-service-taken = outro trainer ainda está rodando no jogo: reinicie o jogo e tente de novo
wand-activate-unsupported = este trainer precisa do modo de carregamento próprio do Wand, que ainda não é suportado
wand-trainer-file-missing = arquivo do trainer não encontrado (404): abra o jogo de novo ou execute o trainer uma vez no Wand

## Panel

panel-drawer-close = Fechar
panel-enter-fullscreen = Entrar em tela cheia
panel-exit-fullscreen = Sair da tela cheia
panel-search-clear = Limpar a busca
panel-link-open = Online
panel-link-connecting = Conectando
panel-link-lost = Offline
panel-connection-title = Conexão
panel-connection-pairing = Para parear outro dispositivo, clique no ícone de celular no topo do Impulse e escaneie o QR Code com o dispositivo que quer conectar.
panel-connection-follows = O idioma e o tema seguem os do Impulse.
panel-connection-address = PC
panel-connection-link = Conexão
panel-connection-since = Desde
panel-link-lost-body = Conexão perdida. Os mods aguardam até o Impulse responder de novo.
panel-placeholder-refused = Falha no pareamento
panel-placeholder-refused-body = O código já foi usado, expirou ou atingiu o limite de tentativas. Escaneie o QR Code do Impulse de novo.
panel-placeholder-outdated = Recarregue a página
panel-placeholder-outdated-body = O Impulse foi atualizado. Recarregue a página para continuar.
panel-placeholder-reload = Recarregar
panel-placeholder-offline = Sem conexão
panel-offline-step-1 = Abra o Impulse no seu PC.
panel-offline-step-2 = Clique no botão de celular na barra de título.
panel-offline-step-3 = Ative o acesso pelo celular e escaneie o QR Code.
panel-offline-step-4 = Mantenha este dispositivo na mesma rede.
panel-placeholder-connecting = Conectando ao Impulse
panel-placeholder-pick = Escolha um jogo
panel-placeholder-pick-body = Abra a biblioteca e escolha um jogo.
panel-placeholder-browse = Abrir a biblioteca
panel-library-title = Biblioteca
panel-library-count = { $count ->
    [0] { $count } jogos
    [one] { $count } jogo
   *[other] { $count } jogos
}
panel-library-search = Buscar jogos
panel-library-playing = Em jogo
panel-library-favorites = Favoritos
panel-library-all = Todos os jogos
panel-library-live = Ativo
panel-library-no-match = Nenhum jogo encontrado para “{ $query }”
panel-library-empty = A biblioteca está vazia.
panel-game-start = Iniciar o jogo e o trainer
panel-game-stop = Parar o trainer
panel-game-favorite = Adicionar aos favoritos
panel-game-unfavorite = Remover dos favoritos
panel-run-idle = Trainer parado
panel-run-starting = Iniciando
panel-run-live = Trainer ativo
panel-run-stopping = Parando
panel-run-failed = Falhou
panel-run-start = Iniciar
panel-run-attach = Conectar
panel-run-stop = Parar
panel-session = Sessão
panel-session-on = { $on }/{ $toggles } ativos
panel-sheet-none = Ainda sem trainer
panel-sheet-none-body = Este jogo ainda não tem trainer. Quando sair um, o Impulse avisa na biblioteca.
panel-sheet-pending = Carregando a lista de mods
panel-sheet-failed = Lista de mods não baixada
panel-sheet-search = Buscar mods
panel-sheet-start-first = Inicie o jogo para usar os mods.
panel-sheet-no-match = Nenhum mod encontrado para “{ $query }”
panel-sheet-refused = { $count ->
    [one] 1 mod não foi aplicado: o trainer pode não servir para esta versão do jogo
   *[other] { $count } mods não foram aplicados: o trainer pode não servir para esta versão do jogo
}
panel-sheet-refused-body = Eles ficam marcados abaixo durante esta sessão.
panel-sheet-matches = { $count ->
    [0] { $count } resultados
    [one] { $count } resultado
   *[other] { $count } resultados
}
panel-section-mods = { $count ->
    [0] { $count } mods
    [one] { $count } mod
   *[other] { $count } mods
}
panel-section-unsupported = { $count } sem suporte: { $kinds }
panel-section-unsupported-found = { $count } sem suporte
panel-cheat-pin = Fixar { $name }
panel-cheat-unpin = Tirar { $name } dos fixados
panel-cheat-keys = Atalhos: { $keys }
panel-cheat-collections = Coleções: { $names }
panel-off = Off
panel-on = On
panel-cheat-waits = Ative { $name } primeiro
panel-cheat-unsupported = Sem suporte
panel-cheat-refused = Não aplicado
panel-cheat-sent = Enviado: { $value }
panel-cheat-game = Jogo: { $value }
panel-actions-reset = Resetar
panel-collections-all = Todos
panel-collections-activate = Ativar
panel-collections-off = Desativar
panel-collections-empty = Nenhum mod aqui ainda
panel-reset-title = Desativar todos os mods?
panel-reset-body = Todos os mods são desativados agora. Fixados e coleções continuam salvos.
panel-cancel = Cancelar
panel-control-press = Ativar
panel-control-apply = Aplicar
panel-control-add = Adicionar
panel-control-choose = Escolher…
panel-control-send = Enviar
panel-control-value-placeholder = valor
panel-control-text-placeholder = texto
panel-control-bytes-placeholder = bytes hex
panel-control-staged = Não aplicado
panel-control-value = { $name }: valor
panel-control-decrease = Diminuir { $name }
panel-control-increase = Aumentar { $name }
panel-control-no-options = Sem opções
panel-notes = Avisos
panel-note-dismiss = Fechar
panel-scan = Escanear QR Code
panel-map = Mapa
panel-map-loading = Carregando o mapa
panel-map-failed = Não foi possível carregar o mapa
panel-map-retry = Tentar de novo
panel-map-missing = Faltam partes do mapa
panel-map-browse = Locais
panel-map-search = Buscar locais e grupos
panel-map-search-in = Buscar neste grupo
panel-map-view = Ver
panel-map-view-count = { $view } ({ $count })
panel-map-built-in = Integradas
panel-map-my-views = Minhas visualizações
panel-map-everything = Tudo
panel-map-nothing = Nada
panel-map-custom = Personalizado
panel-map-unlisted = Visualização salva
panel-map-changed = Alterada
panel-map-found = Achados
panel-map-unfound = Pendentes
panel-map-found-in = Achados · { $group }
panel-map-progress = { $done } / { $total } · { $percent }%
panel-map-on-map = No mapa
panel-map-show-only = Mostrar só este
panel-map-teleportable = Só teleportáveis
panel-map-my-pins = Meus marcadores
panel-map-pack-pins = Marcadores de pacotes
panel-map-manage = Mostrar grupos ocultos e vazios
panel-map-matches = Mostrar só grupos com resultados
panel-map-layers = Camadas
panel-map-style = Estilo do mapa
panel-map-labels = Nomes no mapa
panel-map-regions = Regiões
panel-map-clusters = Agrupar marcadores
panel-map-groups = Grupos
panel-map-empty = Nenhum local encontrado
panel-map-zoom-in = Aproximar
panel-map-zoom-out = Afastar
panel-map-tilt = Inclinar
panel-map-fit = Redefinir visão
panel-map-card-failed = Não foi possível carregar os detalhes
panel-map-photo = Foto
panel-map-photo-failed = Não foi possível carregar esta foto
panel-map-mine = Meu marcador
panel-map-above = Acima do solo
panel-map-below = Abaixo do solo
panel-map-stack = Locais aqui
panel-map-next = Próximo
panel-map-previous = Anterior
panel-map-track = Rastrear
panel-map-stop = Parar
panel-map-follow = Seguir jogador
panel-map-unfollow = Parar de seguir
panel-map-teleport = Teleportar
panel-map-teleport-confirm = Teleportar para { $name }?
panel-map-start = Trainer parado
panel-map-teleport-done = Teleportado
panel-map-no-fix = Aguardando posição do jogador
panel-map-no-height = Altura do jogador indisponível
panel-map-refused = Falha na ação. Confira o mapa no PC.

## Android app

android-pair-title = Parear com seu PC
android-pair-body = No Impulse do seu PC, clique no botão de celular na barra de título e escaneie o QR Code.
android-scan = Escanear QR Code
android-scan-prompt = Aponte para o QR Code no Impulse
android-scan-wrong = Não é um QR Code do Impulse
android-connecting = Conectando ao Impulse
android-unreachable-title = Não foi possível conectar ao Impulse
android-unreachable-body = Confira se o Impulse está aberto com o acesso pelo celular ativado, na mesma rede.
android-retry = Tentar de novo
android-camera-off-title = Sem acesso à câmera
android-camera-off-body = Permita o acesso à câmera nas configurações para escanear o QR Code.
android-network-off-title = Sem acesso à rede local
android-network-off-body = Permita dispositivos por perto nas configurações para alcançar seu PC.
android-settings = Abrir configurações
android-webview-old-title = Atualize o Android System WebView
android-webview-old-body = Esta versão é antiga demais para exibir o painel.
android-update = Atualizar
android-app-update = Há uma nova versão do app
android-app-update-failed = A atualização falhou
android-close = Fechar

## SYNC
sync-title = Mantenha seus mapas em todos os PCs
sync-intro = Entre com o Google uma vez. Os marcadores achados e os que você criou acompanham você em qualquer PC com o Impulse.
sync-connect = Conectar Google Drive
sync-reconnect = Reconectar
sync-waiting = Conclua o login no seu navegador.
sync-open-again = Abrir navegador de novo
sync-cancel = Cancelar
sync-refused = Nada foi conectado.
sync-not-connected = O login não funcionou. Tente de novo.
sync-unreachable = Não foi possível acessar o Google Drive.
sync-note-folder = Só uma pasta oculta do próprio Impulse no seu Drive. Seus outros arquivos ficam fora de alcance.
sync-note-newest = A alteração mais recente prevalece, marcador por marcador, sem perguntas.
sync-note-disconnect = Desconecte quando quiser. O que foi sincronizado continua neste PC.
sync-kept = Sincronizado
sync-kind-maps = Progresso nos mapas e marcadores
sync-kind-maps-hint = marcadores achados, seus marcadores, grupos, ícones
sync-kind-files = Imagens e clipes
sync-kind-files-hint = as mídias dos seus marcadores
sync-kind-keys = Atalhos
sync-kind-keys-hint = os do app e os de cada trainer
sync-connected = Google Drive, conectado
sync-disconnect = Desconectar
sync-state-synced = Sincronizado
sync-state-synced-now = Sincronizado agora mesmo
sync-state-synced-minutes = Sincronizado há { $n } min
sync-state-synced-hours = Sincronizado há { $n } h
sync-state-syncing = Sincronizando
sync-state-unchecked = Ainda não sincronizado
sync-state-offline = Offline
sync-state-signed-out = Entre de novo
sync-state-full = Google Drive cheio
sync-state-failed = Falha na última sincronização
sync-about-synced = verifica a cada poucos minutos e quando você muda algo
sync-about-manual = a sincronização automática está desativada
sync-about-checking = verificando o Google Drive
sync-about-progress = mapa { $done } de { $of }
sync-about-files = imagens e clipes, { $done } de { $of }
sync-about-writing = salvando no Google Drive
sync-about-offline = as alterações esperam aqui até a rede voltar
sync-about-offline-manual = pressione Sincronizar agora quando a rede voltar
sync-about-failed = tentando de novo em alguns minutos
sync-about-failed-manual = pressione Sincronizar agora para tentar de novo
sync-about-unchecked = pressione Sincronizar agora para enviar o que mudou aqui
sync-about-pending = a primeira verificação ainda não rodou
sync-signed-out-title = O Google não aceita mais o login salvo.
sync-signed-out-hint = Nada se perdeu: as alterações aguardam neste PC.
sync-full-title = O Google Drive está cheio.
sync-full-hint = Nada sincroniza até haver espaço.
sync-files-full-hint = Imagens e clipes aguardam espaço. Progresso e marcadores continuam sincronizando.
sync-now = Sincronizar agora
sync-in-drive = No Google Drive
sync-in-drive-hint = tudo o que o Impulse guarda lá
sync-in-drive-of = tudo o que o Impulse guarda lá, dos seus { $size }
sync-auto = Sincronizar automaticamente
sync-auto-hint = ao alterar algo, ao iniciar e a cada poucos minutos
sync-stays = Fica em cada PC: câmera e visualização, instalações, janela.
sync-privacy = Política de privacidade
