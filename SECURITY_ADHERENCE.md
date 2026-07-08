# Aderencia a Seguranca da Informacao

Este documento declara como este repositorio atende, em escopo inicial, as diretrizes da **NSI.04 - Norma de Desenvolvimento Seguro** (SciELO/FapUNIFESP), alinhada a NBR ISO/IEC 27.001:2022 e a LGPD.

> Documento inicial de escopo de SI. Deve ser mantido atualizado a cada mudanca relevante de arquitetura, dependencia critica, superficie de exposicao, classificacao de dados ou fluxo de tratamento de dados pessoais. Revisar no minimo a cada release maior.

## 1. Identificacao

| Campo | Valor |
|---|---|
| Nome do sistema | Eventos BHL SciELO (`eventos_bhlscielo_org`) |
| Responsavel tecnico | A definir pelo gestor do servico |
| Classificacao da informacao tratada | Publica para catalogo de eventos; Restrita para dados de sugestao/administracao e arquivos internos de base |
| Dados pessoais tratados (LGPD)? | Sim, potencialmente: nome, e-mail e demais dados informados no formulario "Indicacao de Evento"; tambem podem existir contatos associados aos registros de eventos |
| Ambiente de producao | Aplicacao PHP legado conteinerizada em Docker, imagem `eventos-bhlscielo-org:php85`, PHP 8.5.8, Alpine Linux 3.24, binario legado `wxis.exe` 32-bit e bases ISIS em filesystem |

### 1.1 Escopo inicial de Seguranca da Informacao

**Objetivo do sistema:** disponibilizar publicamente consulta, navegacao e indicacao de eventos relacionados ao BHL SciELO, com processamento legado baseado em PHP, XSLT, IsisScript/WXIS e bases ISIS locais.

**Fronteira tecnica em escopo:**

- Codigo-fonte PHP em `htdocs/`.
- Scripts IsisScript/WXIS em `cgi-bin/`.
- Bases de dados locais em `bases/`.
- Artefatos de containerizacao: `Dockerfile`, `docker-compose.yml` e arquivos em `docker/`.
- Servico HTTP publicado pelo container na porta interna `80`, mapeavel pela variavel `EVENTOS_PORT`.
- Relatorios e evidencias de seguranca gerados no repositorio, incluindo `zap-report.html`.

**Fora do escopo desta definicao inicial:**

- Infraestrutura externa ao container, como balanceador, proxy reverso, DNS, certificado TLS, firewall e monitoramento corporativo.
- Processo formal de publicacao em producao, GMUD e aprovadores institucionais.
- Pentest manual completo e analise de negocio dos formularios administrativos.
- Politica institucional de retencao, descarte e base legal LGPD, ainda a ser validada com o responsavel do sistema.

**Ativos de informacao em escopo:**

| Ativo | Localizacao | Classificacao inicial | Observacao |
|---|---|---|---|
| Paginas publicas e assets | `htdocs/` | Publica | Conteudo exposto na web |
| Bases ISIS de eventos | `bases/` | Interna/Restrita | Podem conter metadados e contatos de eventos |
| Scripts WXIS/IsisScript | `cgi-bin/` | Interna | Logica de consulta e escrita nas bases |
| Configuracao de runtime | `docker/`, `Dockerfile`, `docker-compose.yml` | Interna | Define superficie de exposicao e hardening |
| Relatorios de seguranca | `zap-report.html`, scans de imagem | Interna | Podem revelar detalhes tecnicos do ambiente |

**Interfaces e entradas externas:**

- Requisicoes HTTP publicas para a home e paginas de busca.
- Parametros `GET` e `POST` consumidos por `xmlListT.php`, XSLT e `wxis.exe`.
- Formulario de indicacao de evento, com possivel coleta de nome, e-mail e dados descritivos.
- Acesso direto controlado pelo roteador PHP a `/cgi-bin/wxis.exe`.

**Principais ameacas consideradas inicialmente:**

- XSS refletido ou armazenado em conteudo gerado por XSLT/IsisScript.
- Manipulacao de parametros `xml[]`, `xsl`, `select1`, `lang` e caminhos de documentos.
- Exposicao de erros PHP, caminhos internos e detalhes de runtime.
- Uso indevido do endpoint `wxis.exe` para consultar ou alterar bases.
- Vulnerabilidades em imagem de container e bibliotecas do runtime.
- Perda/corrupcao das bases ISIS por ausencia de backup testado.

**Controles ja aplicados nesta revisao inicial:**

- Atualizacao do runtime para PHP 8.5.8.
- Container final baseado em Alpine Linux 3.24, reduzindo CVEs da base Debian.
- Remocao de Apache do runtime e uso de roteador PHP controlado.
- Preservacao de compatibilidade com `wxis.exe` via bibliotecas glibc 32-bit isoladas.
- Cabecalhos de seguranca HTTP: `X-Frame-Options`, `X-Content-Type-Options`, `Content-Security-Policy`, `Permissions-Policy`, `Referrer-Policy`, COOP/COEP/CORP.
- Desativacao de `X-Powered-By` e exibicao de erros PHP ao usuario final.
- Execucao de OWASP ZAP Baseline com `0 FAIL`, `4 WARN`, `63 PASS`.
- Correcao de exposicao de erro causada por reordenacao de parametros `xml[]`.

## 2. Controles de seguranca aplicados (NSI.04 §3)

- [ ] Segregacao entre ambientes de dev, teste e producao (§3.1) — **Pendente de definicao formal.** O repositorio possui Docker local; ambientes institucionais ainda nao foram documentados.
- [x] Controle de acesso ao banco de dados com permissoes minimas necessarias, sem uso de usuario root (§3.2) — **Nao ha SGBD relacional.** O sistema usa bases ISIS em filesystem; permissao de arquivos foi restringida no container para o usuario/grupo da aplicacao.
- [x] Senhas e segredos gerenciados fora do codigo-fonte (§3.3) — **Parcialmente atendido.** Nao foram identificados segredos obrigatorios no runtime atual; variaveis como `EVENTOS_PORT` e `EVENTOS_SERVER_NAME` sao externas. Requer varredura de segredos antes de publicacao.
- [ ] Comunicacao via HTTPS/TLS em todas as interfaces expostas (§3.4) — **Fora do container.** O container serve HTTP; HTTPS deve ser terminado em proxy reverso/balanceador de producao.
- [x] Prevencao a SQL Injection, XSS e quebra de autenticacao/sessao (§3.5) — **Parcialmente atendido.** Nao ha SQL; foram adicionados headers e reduzida exposicao de erro. Restam alertas ZAP de XSS potencial em atributos HTML controlaveis pelo usuario.
- [ ] Logs de auditoria implementados conforme criticidade do sistema (§3.6) — **Pendente.** Logs atuais sao operacionais do servidor PHP/container; eventos de negocio e alteracoes em bases ainda nao possuem trilha formal.
- [ ] Procedimento de backup e teste de restauracao definido (§3.7) — **Pendente.** Necessario definir backup de `bases/` e teste periodico de restauracao.
- [x] Dados sensiveis criptografados em transito e em repouso, sem algoritmos obsoletos (MD5, SHA1, DES/3DES, RC2/RC4, MD4) (§3.8) — **Parcialmente atendido.** Transito depende de HTTPS no proxy. Nao foi identificado uso ativo de algoritmos obsoletos no runtime Docker; criptografia em repouso das bases depende da infraestrutura.

## 3. Pipeline de CI/CD e verificacao automatizada

| Ferramenta | Finalidade | Gate obrigatorio? |
|---|---|---|
| SonarQube | Qualidade de codigo e SAST | Recomendado; ainda nao configurado |
| Trivy | Vulnerabilidades na imagem de container | Sim, recomendado antes de homologacao/producao |
| SBOM | Inventario de dependencias (software bill of materials) | Sim, recomendado para rastreabilidade |
| OWASP ZAP Baseline | DAST/passive scan de seguranca web | Sim para releases que alterem superficie HTTP |
| Docker Compose | Build e execucao local/homologacao tecnica | Nao e gate, mas e evidencia operacional |
| ArgoCD | Deploy controlado em homologacao/producao | A definir conforme plataforma de producao |

**Criterio inicial de aprovacao do gate:**

- Zero vulnerabilidades criticas/altas sem excecao documentada na imagem final.
- OWASP ZAP Baseline com `FAIL = 0`.
- `WARN` do ZAP triados, com correcao aplicada ou risco aceito documentado.
- Aplicacao deve passar smoke test minimo: home, busca e `/cgi-bin/wxis.exe` funcionando com charset ISO-8859-1 correto.

**Evidencia atual:**

- OWASP ZAP Baseline: `0 FAIL`, `4 WARN`, `63 PASS`.
- Relatorio: `zap-report.html`.
- Container validado em `http://127.0.0.1:8081/`.

## 4. Ciclo de vida (NSI.04 §4)

- [x] Requisitos de seguranca levantados junto as partes interessadas (§4.1) — **Definicao inicial neste documento.** Requer validacao do responsavel do sistema.
- [x] Riscos de seguranca avaliados no planejamento (§4.2) — **Inicial.** Riscos tecnicos mapeados a partir de container, ZAP e revisao do legado.
- [x] Separacao de ambientes validada na analise (§4.3) — **Parcial.** Docker local definido; segregacao institucional dev/homolog/prod ainda precisa ser formalizada.
- [x] Revisao de codigo por membro qualificado antes do merge (§4.4) — **Parcial.** Revisao tecnica realizada nesta intervencao; processo de PR/reviewer ainda deve ser instituido.
- [x] Testes com dados ficticios/anonimizados, ambiente de teste isolado (§4.5) — **Parcial.** Testes executados em container local; confirmar que `bases/` nao contem dados pessoais reais antes de uso em homologacao publica.
- [ ] Plano de implantacao com procedimento de rollback (§4.6) — **Pendente.** Criar runbook com imagem anterior, backup de `bases/` e criterios de rollback.
- [ ] Processo de manutencao com aplicacao de patches e gestao de mudancas — GMUD (§4.7) — **Pendente.** Definir periodicidade de rebuild, scans e responsaveis.

## 5. Desenvolvimento terceirizado (se aplicavel, NSI.04 §6)

- [ ] Contrato preve clausulas de confidencialidade e propriedade intelectual — **A definir.**
- [ ] Acesso do terceiro limitado ao estritamente necessario — **A definir.**
- [x] Revisoes de codigo e auditorias tecnicas realizadas — **Parcial.** Revisao tecnica e ZAP baseline realizados nesta etapa; nao substitui auditoria formal ou pentest.

## 6. Excecoes e riscos aceitos

Registrar aqui qualquer desvio das diretrizes acima, com justificativa tecnica, aprovacao e prazo de mitigacao, conforme previsto na NSI.04 (secao 3, introducao).

| Desvio | Justificativa | Aprovado por | Prazo de mitigacao |
|---|---|---|---|
| Uso de `wxis.exe` legado 32-bit | Dependencia funcional do sistema e das bases ISIS; mantido com bibliotecas glibc 32-bit isoladas no container | A definir | Avaliar substituicao ou encapsulamento adicional em roadmap |
| JavaScript inline e CSP com `unsafe-inline` | Aplicacao legada usa handlers e scripts inline; remocao imediata pode quebrar fluxos | A definir | Refatorar templates XSL/PHP para JS externo e CSP sem `unsafe-inline` |
| Alerta ZAP "User Controllable HTML Element Attribute" | Possivel XSS em atributo HTML gerado por fluxo legado; requer revisao pontual de XSLT/escape | A definir | Corrigir antes de publicacao em producao ou registrar aceite formal |
| HTTPS nao terminado no container | TLS normalmente fica no proxy reverso/balanceador de producao | A definir | Documentar proxy, certificado, HSTS e politica TLS antes do deploy |
| Logs de auditoria de negocio ausentes | Sistema legado nao possui trilha formal para alteracoes em bases | A definir | Instrumentar eventos de escrita/administracao conforme criticidade |
| Backup/restauracao nao documentados | Bases ISIS sao arquivos locais e exigem procedimento proprio | A definir | Criar rotina de backup e teste de restauracao antes de producao |

## 7. Historico

| Data | Alteracao | Responsavel |
|---|---|---|
| 2026-07-08 | Criacao da definicao inicial de escopo de SI e preenchimento de aderencia NSI.04 | Codex |

---
*Referencia normativa: NSI.04 - Norma de Desenvolvimento Seguro, v3.2 (07/07/2025).*
