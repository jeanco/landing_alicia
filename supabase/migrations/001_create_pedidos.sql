-- Tabla para almacenar los pedidos y solicitudes del formulario web
CREATE TABLE IF NOT EXISTS public.pedidos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  folio text NOT NULL DEFAULT ('PED-' || upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 6))),
  full_name text NOT NULL CHECK (char_length(trim(full_name)) >= 2),
  phone text NOT NULL CHECK (char_length(regexp_replace(phone, '\D', '', 'g')) >= 8),
  client_type text NOT NULL,
  interest text NOT NULL DEFAULT 'Consulta general',
  message text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'nuevo',
  created_at timestamptz NOT NULL DEFAULT now()
);

-- Índices útiles para consultar pedidos recientes y por estado
CREATE INDEX IF NOT EXISTS idx_pedidos_created_at ON public.pedidos (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_pedidos_status ON public.pedidos (status);

-- Habilitar Row Level Security (RLS)
ALTER TABLE public.pedidos ENABLE ROW LEVEL SECURITY;

-- Permitir que visitantes anónimos (y autenticados) registren nuevos pedidos,
-- sin exponer la lectura de pedidos de otros clientes.
DROP POLICY IF EXISTS "Permitir insertar pedidos publicos" ON public.pedidos;
CREATE POLICY "Permitir insertar pedidos publicos"
  ON public.pedidos
  FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

GRANT INSERT ON TABLE public.pedidos TO anon, authenticated;
