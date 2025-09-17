defmodule Envio do
  def main do
    peso = IO.gets("Ingrese el peso del paquete (KG): \n")
    tipo_cliente = IO.gets("Ingrese el tipo de cliente: \n
    1 = corporativo \n
    2 = estudiante \n
    3 = regular \n")
    |> String.trim()
    servicio = IO.gets("Ingrese el tipo de servicio que desea utilizar: \n
    1 = express \n
    2 = estandar \n")
    |> String.trim()

    calcular_tarifa_final(peso, tipo_cliente, servicio)
    |> generar_mensaje()
    |> mostrar_mensaje()
  end
  defp calcular_tarifa_final(peso, tipo_cliente, servicio) do
    tarifa_base =
      cond do
        peso <= 1 -> 8000
        peso > 1 and peso <= 5 -> 12000
        true -> 20000
      end
    porcentaje_descuento =
      case String.to_integer(tipo_cliente) do
        1 -> 0.15
        2 -> 0.10
        3 -> 0
        true -> IO.puts("Ingrese un tipo de cliente valido")
      end
    descuento = tarifa_base * porcentaje_descuento
    subtotal = tarifa_base - descuento
    porcentaje_recargo =
      case String.to_integer(servicio) do
        1 -> 0.25
        2 -> 0
        true -> IO.puts("Ingrese un servicio valido")
      end
    recargo = tarifa_base * porcentaje_recargo
    total = subtotal + recargo
    {tarifa_base, descuento, subtotal, recargo, total}
  end
  defp generar_mensaje({base, descuento, subtotal, recargo, total}) do
    "El precio base de su envio es de: #{base}\n
    El descuento aplicado a su envio es de: #{descuento}\n
    El recargo aplicado a su envio es de: #{recargo}\n
    El total a pagar por su envio es de: #{total}\n"
  end
  defp mostrar_mensaje(mensaje) do
    IO.puts(mensaje)
  end
end
Envio.main()
