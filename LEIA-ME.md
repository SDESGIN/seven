# SEVEN — V3 | Christmas Edition

## Iniciar no Windows
1. Instale Node.js 20 ou mais recente (https://nodejs.org/).
2. Extraia todos os arquivos do ZIP para uma pasta.
3. Abra `INICIAR.bat`. Na primeira execução, será criado o arquivo `.env` e aberto no Bloco de Notas.
4. Defina `ADMIN_USER` e `ADMIN_PASSWORD` (mínimo 12 caracteres, use uma senha longa e exclusiva). Salve e feche.
5. O site abrirá em http://127.0.0.1:3000. Não há login/cadastro para visitantes.

Também é possível executar `npm start` na pasta. Nenhuma dependência externa de npm é necessária.

## Administração
Atalho **Alt + J**, ou http://127.0.0.1:3000/#admin. Apenas o painel administrativo tem autenticação. Edite os itens, imagens, preços por duração (1, 3, 7, 30 dias e Lifetime; ex.: 29,90), banners, avisos, cupom, cores, FAQ e partículas. Salve e publique. Os arquivos de conteúdo e imagens enviadas são armazenados na pasta `data/`. Não apague essa pasta quando atualizar. O catálogo inicial é vazio, para não inventar produtos ou preços.

## Atualizar da V2
Feche o servidor antigo. Extraia a V3 em outra pasta. Copie a pasta `data/` e o arquivo `.env` da V2 para a V3, se existirem. Faça backup antes. Produtos antigos com um preço único passam a ter esse valor no plano de 1 dia; revise a duração e os demais preços no painel. Campos de preço vazios não aparecem na loja.

## Cupons
Na aba Cupons, escolha a duração mínima. Por padrão SEVENATAL concede 10% somente em 7 dias, 30 dias e Lifetime. Em carrinhos mistos, itens não elegíveis permanecem com preço integral. O servidor recalcula o orçamento ao finalizar. O resumo copiado pode ser alterado fora do site; a equipe precisa conferir os preços no Discord. Se mudar código ou desconto, revise também o texto do aviso e as artes.

## Carrinho e Discord
O usuário adiciona itens, altera quantidades, aplica o cupom SEVENATAL e clica em Adquirir. O site mostra um resumo que pode ser copiado. Finalizar no Discord abre o convite https://discord.gg/F3477ZbGkE. O cliente cola o resumo no atendimento. O site não cria tickets automaticamente, não processa pagamentos nem envia dados automaticamente ao Discord. O preço é estimado; a equipe deve confirmar os valores e a disponibilidade no atendimento. O link pode ser editado no painel, mas links impressos nas artes devem ser atualizados na própria imagem.

## Cookies e privacidade
Cookies essenciais locais: `seven_cart` (30 dias), `seven_privacy` (180 dias) e `seven_session` (sessão administrativa, 8 horas, HttpOnly). Sem rastreadores de publicidade incluídos. O rodapé oferece preferências e limpeza do carrinho. A sessão administrativa não está disponível aos scripts do navegador. O cookie de carrinho não contém dados pessoais.

## Segurança e publicação
A aplicação tem validação de dados no servidor, autenticação administrativa com derivação scrypt, sessões aleatórias, limitação de tentativas de login, verificação de origem em operações de escrita, cabeçalhos de segurança, CSP e restrições de formato e tamanho de uploads. O painel fica desativado se a senha não estiver configurada. Nenhum sistema é invulnerável. Antes de publicar, configure HTTPS, `COOKIE_SECURE=true`, `HOST=0.0.0.0`, `DATA_DIR` em volume persistente, proteção contra abuso no proxy/hospedagem e backups. Restrinja acesso administrativo e não publique `.env` ou a pasta `data/`. Hospedagem precisa suportar Node.js; hospedagem estática isolada não executa o painel. Não confie em valores do resumo do carrinho como prova de pagamento.

## Arquivos visuais
Banners e avatar aprovados da Seven, 66 ícones PNG enviados pelo usuário (na raiz do ZIP (`icon-*.png`)), partículas em canvas. O ZIP de outro projeto encontrado dentro de ICONS.rar não foi incorporado. A animação respeita a opção de redução de movimento do sistema.

## Verificação
Sintaxe JS e servidor verificados; login, gravação, rejeição de escrita sem sessão e cálculo de orçamento testados (1 dia, 3 dias, carrinho misto, Lifetime, cupom inválido e quantidade inválida). O navegador de teste bloqueou a navegação local, então a aparência, a interação completa do carrinho e a responsividade ainda precisam de validação em um navegador real antes de publicar. O projeto não está hospedado online.
