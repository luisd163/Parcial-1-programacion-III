defmodule Cine do
  def main do
    salas = %{
      "s1" => 20,
      "s2" => 30,
      "s3" => 10,
    }
    IO.inspect(salas)

    salas_actualizadas = reservar_sillas(salas, "s1", 10)
    |> IO.inspect()

  end
  defp reservar_sillas(salas, num_sala, sillas_solicitadas) do
    case Map.get(salas, num_sala) do
      nil -> IO.puts("Sala no encontrada \n")

      sillas_disponibles when sillas_disponibles < sillas_solicitadas -> IO.puts("No hay suficientes sillas encontradas \n")

      sillas_disponibles -> salas_actualizadas =
        Map.put(salas, num_sala, sillas_disponibles - sillas_solicitadas)

      salas_actualizadas
    end
  end
end
Cine.main()
