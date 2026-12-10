# Sistema de Gestão de Frota HENET

Aplicação web responsiva para gestão compartilhada da frota, com painel gerencial, cadastro de veículos, custos, manutenções, infrações, incidentes e alertas de saúde. Front-end estático (HTML/CSS/JavaScript), hospedado gratuitamente no GitHub Pages e com dados compartilhados no Supabase.

## Funcionalidades incluídas

- Login por e-mail e senha (Supabase Auth).
- Painel com custo no período, custo por km, saúde média, multas pendentes e veículos ativos.
- Cadastro, edição e exclusão de veículos, custos, manutenções, infrações e incidentes.
- Pesquisa nos registros e filtro por período.
- Indicador de saúde de 0 a 100, com motivos de perda de pontos.
- Alertas de revisão, licenciamento, seguro, manutenção corretiva, multas, incidentes e idade do veículo.
- Dados sincronizados entre usuários autenticados.
- Layout responsivo para computador, tablet e celular.

## 1. Criar o banco no Supabase

1. Acesse https://supabase.com/ e crie um projeto para a HENET.
2. Guarde a senha do banco em local seguro.
3. No projeto, abra **SQL Editor** → **New query**.
4. Abra o arquivo `supabase/schema.sql` deste repositório, copie todo o conteúdo, cole no editor e clique em **Run**.
5. Confira em **Table Editor** se foram criadas as tabelas `veiculos`, `custos`, `manutencoes`, `infracoes` e `incidentes`.

O script ativa Row Level Security (RLS). As políticas permitem leitura e escrita somente a usuários autenticados. Não desative o RLS.

## 2. Configurar o login

1. No Supabase, abra **Authentication** → **Providers** → **Email** e mantenha Email habilitado.
2. Em **Authentication** → **URL Configuration**, configure a URL do futuro GitHub Pages como Site URL e inclua-a em Redirect URLs. Exemplo: `https://SEU-USUARIO.github.io/henet-frota/`.
3. Em **Authentication** → **Users**, crie os usuários autorizados com e-mail e senha temporária. Se a confirmação de e-mail estiver ativa, confirme o usuário conforme as configurações do projeto.
4. Não disponibilize cadastro público. O acesso deve ser criado pelo administrador do Supabase.

> Todos os usuários autenticados terão permissão de cadastrar, editar e excluir registros. Conceda acesso somente a pessoas autorizadas. Para perfis diferentes (administrador, consulta etc.), será necessário implementar uma camada adicional de papéis e políticas RLS.

## 3. Configurar a aplicação

1. No Supabase, abra **Project Settings** → **API** (ou **Data API / API Keys**, conforme a versão do painel).
2. Copie a **Project URL** e a chave pública **anon / publishable**.
3. No GitHub, abra o arquivo `config.js` e substitua os dois valores de exemplo:

```js
window.HENET_CONFIG = {
  SUPABASE_URL: 'https://SEU-PROJETO.supabase.co',
  SUPABASE_ANON_KEY: 'SUA_CHAVE_PUBLICA_ANON_OU_PUBLISHABLE'
};
```

Use somente a chave pública anon/publishable. **Nunca** coloque a chave `service_role` ou qualquer segredo administrativo no navegador, no GitHub ou neste arquivo. A segurança dos dados depende das políticas RLS ativas.

## 4. Publicar no GitHub Pages

1. Entre em https://github.com/ e crie um repositório chamado `henet-frota`.
2. Envie todos os arquivos e pastas deste projeto para a raiz do repositório (incluindo `index.html`, `app.js`, `styles.css`, `config.js`, `supabase/` e `.github/`).
3. Faça o commit na branch `main`.
4. No repositório, abra **Settings** → **Pages**.
5. Em **Build and deployment**, escolha **GitHub Actions**.
6. O workflow `.github/workflows/deploy.yml` fará a publicação automaticamente após o push.
7. Aguarde a execução em **Actions** terminar. O endereço será parecido com `https://SEU-USUARIO.github.io/henet-frota/`.
8. Volte ao Supabase e confirme que esse endereço está nas URLs permitidas de autenticação.

## 5. Teste inicial recomendado

- Entre com uma conta autorizada.
- Cadastre um veículo de teste.
- Cadastre um custo, uma manutenção, uma infração e um incidente de teste.
- Confira os indicadores e alertas no painel.
- Abra o endereço em outro navegador/dispositivo e entre com outro usuário autorizado. Os registros devem ser os mesmos, pois ficam no Supabase.
- Depois do teste, exclua os registros fictícios.

## Estrutura do projeto

```text
henet-frota/
├── index.html
├── styles.css
├── app.js
├── config.js
├── README.md
├── supabase/
│   └── schema.sql
└── .github/
    └── workflows/
        └── deploy.yml
```

## Observações importantes

- O sistema não inclui dados fictícios por padrão; comece cadastrando os dados reais após validar o ambiente.
- O indicador de saúde é uma regra gerencial inicial, não substitui inspeção técnica. Os critérios e pesos podem ser ajustados conforme a política da Frota HENET.
- Os alertas são calculados a partir dos dados cadastrados e aparecem quando o usuário abre/atualiza o sistema. Ainda não há envio automático de e-mail ou WhatsApp.
- O app não faz upload de fotos/documentos nesta versão. O módulo de anexos e armazenamento de comprovantes pode ser acrescentado usando Supabase Storage.
- Faça backup periódico do banco e controle quem recebe credenciais.
- Bibliotecas externas e fontes são carregadas por CDN; a primeira abertura exige conexão com a internet.
