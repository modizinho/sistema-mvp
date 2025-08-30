/*
  # Criar tabela de atendimento

  1. Nova Tabela
    - `atendimento`
      - `id` (uuid, chave primária)
      - `valor` (numeric, valor do pagamento)
      - `forma_pg` (text, forma de pagamento)
      - `created_at` (timestamp, data de criação)

  2. Segurança
    - Habilitar RLS na tabela `atendimento`
    - Adicionar política para permitir inserção de dados
    - Adicionar política para permitir leitura de dados
*/

CREATE TABLE IF NOT EXISTS atendimento (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  valor numeric NOT NULL,
  forma_pg text NOT NULL CHECK (forma_pg IN ('pix', 'dinheiro', 'cartao_credito', 'cartao_debito')),
  created_at timestamptz DEFAULT now()
);

ALTER TABLE atendimento ENABLE ROW LEVEL SECURITY;

-- Política para permitir inserção de dados (qualquer usuário pode inserir)
CREATE POLICY "Permitir inserção de atendimentos"
  ON atendimento
  FOR INSERT
  TO anon
  WITH CHECK (true);

-- Política para permitir leitura de dados (qualquer usuário pode ler)
CREATE POLICY "Permitir leitura de atendimentos"
  ON atendimento
  FOR SELECT
  TO anon
  USING (true);