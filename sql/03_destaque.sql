-- RoleSP: migração 03 (26/11/2026). Destaques "Em alta" e "Clássico de SP".
-- Pode rodar mais de uma vez sem erro (IF NOT EXISTS). Não apaga nem altera dados existentes.
-- Rode no SQL Editor do Neon ANTES de publicar a nova versão da API.

ALTER TABLE roles
  ADD COLUMN IF NOT EXISTS destaque text
    CONSTRAINT roles_destaque_check CHECK (destaque IN ('em_alta', 'classico')),
  ADD COLUMN IF NOT EXISTS destaque_ate date;  -- só para "em_alta": depois dessa data o selo some sozinho

COMMENT ON COLUMN roles.destaque IS 'em_alta | classico | NULL. Escolhido pela curadoria.';
COMMENT ON COLUMN roles.destaque_ate IS 'Último dia (horário de SP) em que o selo em_alta aparece. NULL = sem prazo.';

-- Conferência: deve listar as duas colunas novas.
SELECT column_name, data_type FROM information_schema.columns
WHERE table_name = 'roles' AND column_name IN ('destaque', 'destaque_ate');
