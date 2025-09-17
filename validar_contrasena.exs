defmodule ValidarContrasena do
  def main do
    contrasena =
      IO.gets("Ingrese la contraseña a validar: \n")
      |> validar_contrasena()
      |> IO.inspect()
  end

  defp validar_contrasena(contrasena) do
    case contrasena do
      "" ->
        {:error, "Error, no ingreso una contraseña \n"}

      lista ->
        errores =
          []
          |> validar_longitud(lista)
          |> validar_mayuscula(lista)
          |> validar_numero(lista)
          |> validar_espacios(lista)

        if errores == [] do
          {:ok, "Contraseña segura"}
        else
          {:error, errores}
        end
    end
  end

  defp validar_longitud(errores, contrasena) do
    if String.length(contrasena) < 8,
      do: ["Debe tener al menos 8 caracteres" | errores],
      else: errores
  end

  defp validar_mayuscula(errores, contrasena) do
    if String.match?(contrasena, ~r/[A-Z]/),
      do: errores,
      else: ["Debe contener al menos una letra mayúscula" | errores]
  end

  defp validar_numero(errores, contrasena) do
    if String.match?(contrasena, ~r/[0-9]/),
      do: errores,
      else: ["Debe contener al menos un número" | errores]
  end

  defp validar_espacios(errores, contrasena) do
    if String.contains?(contrasena, " "),
      do: ["No debe contener espacios" | errores],
      else: errores
  end
end

ValidarContrasena.main()
