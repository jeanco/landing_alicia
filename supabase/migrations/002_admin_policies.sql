-- Permitir a usuarios autenticados (panel admin) consultar y actualizar el estado de los pedidos
DROP POLICY IF EXISTS "Permitir leer pedidos a autenticados" ON public.pedidos;
CREATE POLICY "Permitir leer pedidos a autenticados"
  ON public.pedidos
  FOR SELECT
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Permitir actualizar pedidos a autenticados" ON public.pedidos;
CREATE POLICY "Permitir actualizar pedidos a autenticados"
  ON public.pedidos
  FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

GRANT SELECT, UPDATE ON TABLE public.pedidos TO authenticated;
