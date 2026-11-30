# App de Monitoramento de Medicamentos

Aplicativo mobile assistivo que ajuda a pessoa a lembrar de tomar seus remédios e a controlar o que já foi tomado e o que ainda falta tomar. Este repositório contém o banco de dados (MySQL) do Trabalho Final.

## Links

- **Protótipo navegável (Figma):** [COLE AQUI O LINK DO FIGMA]
- **Repositório (GitHub):** [COLE AQUI O LINK DESTE REPOSITÓRIO]

## Integrantes

| Nome | Usuário no GitHub | Parte do código (commit) |
|------|-------------------|--------------------------|
| [Nome] | catarinafarsoni | [ex.: 01_schema_base.sql] |
| [Nome] | gabiangelicacl| [ex.: 02_lgpd.sql] |
| [Nome] | catarinafarsoni| [ex.: 03_cuidador_preferencias.sql] |
| [Nome] | ccampagnolli0-star | [ex.: 04_auditoria.sql] |
| [Nome] | ccampagnolli0-star| [ex.: 05_dados_teste.sql] |

## Como executar

Requer MySQL 8.0.16 ou superior (MySQL Workbench). Execute os arquivos da pasta `sql` **nesta ordem**:

| Ordem | Arquivo | O que faz |
|-------|---------|-----------|
| 1 | `01_schema_base.sql` | Cria o banco e as tabelas de usuário, medicamento, horário e registro de dose |
| 2 | `02_lgpd.sql` | Termos, consentimentos, solicitações do titular e rotina de anonimização |
| 3 | `03_cuidador_preferencias.sql` | Vínculo de cuidador e preferências de acessibilidade e notificação |
| 4 | `04_auditoria.sql` | Tabela de log de auditoria |
| 5 | `05_dados_teste.sql` | Dados de exemplo e consultas de teste |

## Telas do protótipo e tabelas do banco

| Tela do protótipo | Tabelas utilizadas |
|-------------------|--------------------|
| Cadastro e Login | `usuario`, `consentimento`, `termo_versao` |
| Hoje (doses do dia) | `registro_dose`, `horario_medicamento`, `medicamento` |
| Alerta de dose (Tomei, Adiar, Pular) | `registro_dose`, `log_auditoria` |
| Adicionar e editar medicamento | `medicamento`, `horario_medicamento` |
| Lista de medicamentos e estoque baixo | `medicamento` |
| Histórico e relatório de adesão | `registro_dose` |
| Perfil e acessibilidade | `usuario`, `preferencia_usuario` |
| Notificações | `preferencia_usuario` |
| Privacidade (consentimentos, exportar dados, excluir conta) | `consentimento`, `solicitacao_titular`, `usuario` |
| Cuidador (convite e painel) | `cuidador_vinculo`, `consentimento` |

## Auditoria

A tabela `log_auditoria` guarda quem fez a ação, em qual tabela, qual registro, o valor antes e depois e a data e hora. Ela registra, por exemplo, a confirmação de uma dose, a alteração de medicamento e a revogação de consentimento.

## LGPD

Dados de saúde são dados pessoais sensíveis (LGPD, art. 11). O banco prevê:

- **Consentimento específico** por finalidade (`consentimento`), com versão do termo e data de concessão e de revogação.
- **Direitos do titular** (`solicitacao_titular`): acesso, correção, portabilidade, exclusão e revogação de consentimento.
- **Anonimização** ao excluir a conta: apaga dados de saúde e identificadores pessoais e mantém o registro de auditoria.
- **Minimização:** a senha é guardada apenas como hash e o cuidador só acessa os dados com consentimento do paciente.
