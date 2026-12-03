# App de Monitoramento de Medicamentos

Aplicativo mobile assistivo que ajuda a pessoa a lembrar de tomar seus remédios e a controlar o que já foi tomado e o que ainda falta tomar. Este repositório contém o banco de dados (MySQL) do Trabalho Final.

## Links

- **Protótipo navegável (Figma):** https://www.figma.com/proto/GeWJNDvTRmUCW4jgUedrTe/App-Medicamentos---Prot%C3%B3tipo?node-id=137-348&p=f&t=yYHFmvuZEA9Xvnq6-0&scaling=min-zoom&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=137%3A348 
- **Repositório (GitHub):** https://github.com/catarinafarsoni/app-medicamentos-bd

## Integrantes

| Nome | Usuário no GitHub | Parte do código (commit) |
|------|-------------------|--------------------------|
| Catarina | catarinafarsoni |  01_schema_base.sql |
| Gabriela | gabiangelicac |  02_lgpd.sql |
| Catarina | catarinafarsoni |  03_cuidador_preferencias.sql |
| Carolina |ccampagnolli0-star   |  04_auditoria.sql |
| Carolina| ccampagnolli0-star  |  05_dados_teste.sql |
| Gabriela | gabiangelicac |  06_ajustes_telas.sql|

## Como executar

Requer MySQL 8.0.16 ou superior (MySQL Workbench). Execute os arquivos `.sql` deste repositório **nesta ordem**:

| Ordem | Arquivo | O que faz |
|-------|---------|-----------|
| 1 | `01_schema_base.sql` | Cria o banco e as tabelas de usuário, medicamento, horário e registro de dose |
| 2 | `02_lgpd.sql` | Termos, consentimentos, solicitações do titular e rotina de anonimização |
| 3 | `03_cuidador_preferencias.sql` | Vínculo de cuidador e preferências de acessibilidade e notificação |
| 4 | `04_auditoria.sql` | Tabela de log de auditoria |
| 5 | `05_dados_teste.sql` | Dados de exemplo e consultas de teste |
| 6 | `06_ajustes_telas.sql` | Coluna de adiamento de dose, recuperação de senha e consultas das telas de histórico |

## Telas do protótipo e tabelas do banco

| Tela | Tabelas utilizadas |
|-------------------|--------------------|
| Login | `usuario`, `recuperacao_senha` (esqueci minha senha) |
| Cadastro | `usuario`, `consentimento`, `termo_versao` |
| Hoje (doses do dia) | `registro_dose`, `horario_medicamento`, `medicamento` |
| Alerta de dose (Tomei, Adiar, Pular) | `registro_dose` (status e `adiada_ate`), `log_auditoria` |
| Adicionar medicamento | `medicamento`, `horario_medicamento` |
| Lista de medicamentos e estoque baixo | `medicamento` |
| Histórico (Semana e Mês) | `registro_dose` (porcentagem de adesão por dia e por semana) |
| Perfil e acessibilidade | `usuario`, `preferencia_usuario` |
| Privacidade (consentimentos e direitos do titular) | `consentimento`, `solicitacao_titular` |
| Exportar meus dados | `solicitacao_titular` (tipo portabilidade) |
| Corrigir meus dados | `usuario`, `solicitacao_titular` (tipo correção), `log_auditoria` |

A tabela `cuidador_vinculo` já está prevista na modelagem para o acompanhamento por um cuidador, que é uma funcionalidade opcional e não faz parte das telas deste protótipo.

## Auditoria

A tabela `log_auditoria` guarda quem fez a ação, em qual tabela, qual registro, o valor antes e depois e a data e hora. Ela registra, por exemplo, a confirmação de uma dose, a alteração de medicamento, a correção de dados pessoais e a revogação de consentimento.

## LGPD

Dados de saúde são dados pessoais sensíveis (LGPD, art. 11). O banco prevê:

- **Consentimento específico** por finalidade (`consentimento`), com versão do termo e data de concessão e de revogação.
- **Direitos do titular** (`solicitacao_titular`): acesso, correção, portabilidade (exportar os dados), exclusão e revogação de consentimento.
- **Anonimização** ao excluir a conta: apaga dados de saúde e identificadores pessoais e mantém o registro de auditoria.
- **Minimização:** a senha e o código de recuperação são guardados apenas como hash, e o cuidador só acessa os dados com consentimento do paciente.
