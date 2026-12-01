# Relaciones familiares en Prolog

El programa deduce parentescos a partir de una familia ficticia de tres generaciones. En cada hecho de la forma `progenitor(P, H)`, el primer argumento es el padre o la madre y el segundo es su hijo o hija.

| Progenitores | Hijos |
|---|---|
| Rosa y Luis | Ana y Diego |
| Ana y Mario | Sofía y Pablo |
| Diego y Elena | Lucía |

## Consultas en SWI-Prolog

Abre CMD en la carpeta del proyecto y ejecuta `swipl -q -s familia.pl`. Escribe las consultas en el indicador `?-`. Usa punto y coma para pedir otra solución y `halt.` para salir. Los nombres en el código se escriben en minúsculas y sin acentos.

| Consulta | Respuesta | Razón |
|---|---|---|
| `hijo(pablo, ana).` | true | Ana figura como progenitora de Pablo. |
| `hermanos(sofia, pablo).` | true | Comparten a Ana y Mario. |
| `primos(sofia, pablo).` | false | Los datos los relacionan como hermanos. |
| `primos(lucia, Quien).` | sofia y pablo | Diego, padre de Lucía, es hermano de Ana. |
| `tio_o_tia(Quien, sofia).` | diego | Diego es hermano de su madre. |
| `abuelo_o_abuela(rosa, lucia).` | true | Rosa es madre de Diego y Diego es padre de Lucía. |

Los hechos almacenan los vínculos directos. Las reglas combinan esos hechos para deducir parentescos. Una consulta con nombres concretos comprueba el vínculo, mientras que una variable como `Quien` permite encontrar a cada persona que lo cumple. La regla recursiva `ancestro/2` sigue los vínculos desde un progenitor hasta sus descendientes.

## Pruebas

Ejecuta `swipl -s pruebas.pl -g run_tests -t halt` desde la carpeta del proyecto. Los diez casos comprueban relaciones verdaderas, relaciones falsas y respuestas con variables. 

<img width="871" height="533" alt="image" src="https://github.com/user-attachments/assets/b9138573-d7fd-4adc-9934-2e7377105fb6" />

