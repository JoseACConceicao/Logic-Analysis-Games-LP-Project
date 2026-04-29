# LP - Project / Projeto
---
[English](#english) | [Português](#português)

---

<a name="english"></a>
## English

### Description
This project was developed as part of the Logic to Programming course at **IST**. It consists of a robust set of Prolog predicates designed to handle complex data analysis, interactive word games (Wordle-style), and automated scheduling with constraints.

The codebase has been fully refactored to English, following professional standards.

### Project Structure
- `proj.pl`: Core logic implementation including data analysis and word puzzles.
- `play.pl`: Interactive game interface to play the word guessing game.
- `bd_students.pl`: Database containing student records (anonymized).
- `word_lists.pl`: Collections of words for the game.
- `auxiliaryCode.pl`: Mathematical utilities (e.g., rounding).

### How to Use
1. **Prerequisites**: Install [SWI-Prolog](https://www.swi-prolog.org/).
2. **Load the project**:
   Open your terminal in the project directory and run:
   ```bash
   swipl -s proj.pl
   ```
   Alternatively, start `swipl` and load the file inside the interpreter:
   ```prolog
   ?- [proj].
   ```
3. **Run the Game**:
   The interactive game is in a separate file. Load it and start a session:
   ```prolog
   ?- [play].
   ?- play(mini, 5, 6, hint3).
   ```
4. **Data Analysis**:
   Queries return results in variables (starting with a capital letter).
   ```prolog
   % Average grade for students aged 16-18
   ?- averageGradeByAge(16, 18, Average).
   
   % Students with health alerts
   ?- healthAlert(7, 4, 6, StudentList).
   ```
5. **Movie Marathon Scheduling**:
   Calculate schedules based on constraints. In Prolog, if there are multiple solutions, press `;` to see the next one or `.` to stop.
   ```prolog
   % Example with restrictions: 
   % m1 only at session 1, m2 must be horror (only allowed in sessions 3, 4, 7)
   ?- movieMarathon([m1, m2], [onlyAt(m1, 1), horror(m2)], Schedules).
   
   % Available restrictions:
   % horror(M), onlyAt(M, S), neverAt(M, S), followedBy(M1, M2), notFollowedBy(M1, M2), before(M1, M2)
   ```

---

<a name="português"></a>
## Português

### Descrição
Este projeto foi desenvolvido no âmbito da unidade curricular de Programação Lógica no **IST**. Consiste num conjunto robusto de predicados Prolog desenhados para lidar com análise de dados complexos, jogos de palavras interativos (estilo Wordle) e agendamento automático com restrições.

O código foi totalmente refatorado para inglês, seguindo padrões profissionais.

### Estrutura do Projeto
- `proj.pl`: Implementação da lógica central, incluindo análise de dados e puzzles.
- `play.pl`: Interface interativa para o jogo de adivinhação de palavras.
- `bd_students.pl`: Base de dados contendo registos de estudantes (anonimizada).
- `word_lists.pl`: Coleções de palavras para o jogo.
- `auxiliaryCode.pl`: Utilitários matemáticos (ex: arredondamento).

### Como Utilizar
1. **Pré-requisitos**: Instalar o [SWI-Prolog](https://www.swi-prolog.org/).
2. **Carregar o projeto**:
   Abra o terminal no diretório do projeto e execute:
   ```bash
   swipl -s proj.pl
   ```
   Alternativamente, inicie o `swipl` e carregue o ficheiro dentro do interpretador:
   ```prolog
   ?- [proj].
   ```
3. **Correr o Jogo**:
   O jogo interativo está num ficheiro separado. Carregue-o e inicie uma sessão:
   ```prolog
   ?- [play].
   ?- play(mini, 5, 6, hint3).
   ```
4. **Análise de Dados**:
   As consultas (queries) devolvem resultados em variáveis (começam com letra maiúscula).
   ```prolog
   % Média de notas para alunos entre 16 e 18 anos
   ?- averageGradeByAge(16, 18, Average).
   
   % Alunos com alerta de saúde
   ?- healthAlert(7, 4, 6, StudentList).
   ```
5. **Agendamento de Maratona de Filmes**:
   Calcule agendamentos baseados em restrições. No Prolog, se existirem múltiplas soluções, pressione `;` para ver a próxima ou `.` para parar.
   ```prolog
   % Exemplo com restrições: 
   % m1 apenas na sessão 1, m2 tem de ser terror (apenas permitido nas sessões 3, 4, 7)
   ?- movieMarathon([m1, m2], [onlyAt(m1, 1), horror(m2)], Programacoes).
   
   % Restrições disponíveis:
   % horror(M), onlyAt(M, S), neverAt(M, S), followedBy(M1, M2), notFollowedBy(M1, M2), before(M1, M2)
   ```
---
