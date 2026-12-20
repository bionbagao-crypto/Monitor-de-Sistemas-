# Monitor de Sensores — UniSoM

**Disciplina:** Programação II  
**Curso:** Engenharia Electrónica — 1.º Ano  
**Linguagem:** C11  
**Compilador recomendado:** GCC (MSYS2 UCRT64)  
**Editor:** Visual Studio Code

## 1. Descrição

Aplicação de terminal para gerir sensores de temperatura, processar leituras recebidas por ficheiro CSV, calcular estatísticas, gerar alarmes e produzir relatórios.

## 2. Estrutura

- `src/`: implementação dos módulos.
- `include/`: ficheiros de cabeçalho.
- `dados/`: ficheiros CSV de entrada.
- `relatorios/`: relatórios e registo de alarmes.
- `tests/`: testes automáticos com `assert`.

## 3. Configuração no Windows 11

Instale o MSYS2 e o conjunto GCC UCRT64. Adicione `C:\msys64\ucrt64\bin` ao PATH e instale a extensão C/C++ da Microsoft no VS Code.

Abra a pasta principal do projecto no VS Code.

## 4. Compilar

No terminal PowerShell, dentro da pasta `MonitorDeSensores`, execute:

```powershell
.\compilar.bat
```

Ou compile manualmente:

```powershell
gcc -std=c11 -Wall -Wextra -Wpedantic -Iinclude src\main.c src\sensores.c src\leituras.c src\alarmes.c src\ficheiros.c src\ordenacao.c -o MonitorDeSensores.exe
```

Executar:

```powershell
.\MonitorDeSensores.exe
```

## 5. Executar os testes

```powershell
.\testar.bat
```

Os testes verificam inserção, remoção, pesquisa binária, fila circular, matriz, estatísticas, recursividade e pilha.

## 6. Formato dos ficheiros

`sensores.csv`:

```text
id;nome;limite
1;Sensor Sala 1;30.0
```

`leituras.csv`:

```text
id;hora;valor
1;8;24.5
```

Os cabeçalhos são opcionais. A hora deve estar entre 0 e 23.

## 7. Funcionalidades implementadas

1. Lista ligada para gestão de sensores.
2. Fila circular para processamento pela ordem de chegada.
3. Matriz dinâmica sensor × hora. Cada célula mantém todas as leituras dessa hora.
4. Pilha de alarmes (LIFO).
5. Máximo por função recursiva.
6. Pesquisa binária por ID através de um índice auxiliar ordenado.
7. Ordenação crescente pela média usando Bubble Sort.
8. Relatório de estatísticas e registo de alarmes.
9. Modularização, validação básica, tratamento de erros, libertação de memória e testes `assert`.

## 8. Complexidades principais

- Inserção na lista ligada: O(n), devido à verificação de ID duplicado.
- Remoção na lista ligada: O(n).
- Pesquisa linear na lista: O(n).
- Construção do índice ordenado: O(n log n), usando `qsort`.
- Pesquisa binária: O(log n).
- Enfileirar/desenfileirar: O(1).
- Empilhar/desempilhar: O(1).
- Ordenação Bubble Sort: O(n²).
- Cálculo de estatísticas: O(R), sendo R o total de leituras do sensor.
- Máximo recursivo: O(R), com profundidade de recursão proporcional ao número de leituras.

## 9. Notas de utilização

- O programa carrega `dados/sensores.csv` ao iniciar.
- A opção de processamento lê `dados/leituras.csv`.
- Para voltar a processar leituras desde o início, escolha novamente a opção 2; a matriz anterior é substituída.
- Os alarmes são acrescentados a `relatorios/alarmes.log`.
- O relatório é criado em `relatorios/relatorio.txt`.
- A fila tem capacidade de 1000 leituras por processamento. Se excedida, as leituras restantes não entram na fila e é apresentado um aviso.
- A matriz guarda todas as leituras recebidas por sensor e por hora, inclusive várias leituras na mesma hora.
