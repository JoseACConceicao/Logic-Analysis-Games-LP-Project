/**
 * Word Guessing Game Module.
 * Implementation of the main game loop and move evaluation.
 * @file play.pl
 */

:- encoding(utf8).

/**
 * Evaluates a move using a specific hint rule.
 * @param MysteryWord The word to be guessed.
 * @param Guess The player's guess.
 * @param HintType The type of hint to use (hint1, hint2, or hint3).
 * @param Hint The resulting hint list.
 */
evaluateMove(MysteryWord, Guess, HintType, Hint) :-
   % Use univ (=..) to dynamically call the hint predicate
   F =.. [HintType, MysteryWord, Guess, Hint],
   call(F).

% ----------

/**
 * Main predicate to start a new game.
 * @param Id The identifier for the word list to use.
 * @param Size The length of the mystery word.
 * @param MaxGuesses The maximum number of allowed attempts.
 * @param HintType The type of hint logic (hint1, hint2, or hint3).
 */
play(Id, Size, MaxGuesses, HintType) :- 
    % Fetch the word list
    word_list(Id, Words),
    % Filter words by the specified size
    findall(WordN, (member(WordN, Words), 
                        wordSize(WordN, Size)),
                        WordListN),
    % Select a random word from the filtered list
    random_member(MysteryWord, WordListN),
    % write(MysteryWord), nl, % Uncomment to cheat for debugging
    % Start the first move
    move(MysteryWord, MaxGuesses, HintType, 1).

% ----------

/**
 * Recursive predicate representing a single move (attempt) in the game.
 * @param MysteryWord The target word to guess.
 * @param MaxGuesses The maximum number of attempts allowed.
 * @param HintType The hint logic being used.
 * @param MoveNumber The current attempt number.
 */

% Case: Maximum attempts exceeded
move(MysteryWord, MaxGuesses, _, MoveNumber) :- 
    MoveNumber > MaxGuesses, 
    nl, write('You have run out of guesses. The word was: '), 
    write(MysteryWord), !.    
    
% Case: Processing a guess
move(MysteryWord, MaxGuesses, HintType, MoveNumber) :- 
    nl, write('Suggest a word: '), read(Guess),
    
    % Convert words to character lists
    string_chars(MysteryWord, MysteryChars),
    string_chars(Guess, GuessChars),
    
    % Calculate lengths
    length(MysteryChars, Size1),
    length(GuessChars, Size2),
    
    (
        % Check if guess has the correct size
        Size1 =\= Size2, !, 
        nl, write("The word must have "), write(Size1), write(" letters."), nl,
        % Retry the same move number
        move(MysteryWord, MaxGuesses, HintType, MoveNumber)
    ;
        % Evaluate the move
        evaluateMove(MysteryWord, Guess, HintType, Hint),
        
        (
            % Player wins
            Guess = MysteryWord, write('Well done!'), !
        ;
            % Display hint and proceed to next move
            displayHint(GuessChars, Hint), nl,
            NextMoveNumber is MoveNumber + 1,
            move(MysteryWord, MaxGuesses, HintType, NextMoveNumber)
        )
    ).

% ----------

/**
 * Displays the guess with colored feedback based on the hint list.
 * Green (2) for exact match, Yellow (1) for present but misplaced, Red (0) for mismatch.
 * @param GuessChars The list of characters in the guess.
 * @param HintList The list of hint codes for each character.
 */
displayHint([], []) :- !.

displayHint([HChar | TChars], [HCode | TCodes]) :- 
    (
        % Exact match: Green
        HCode = 2, ansi_format([bold,fg(green)], '~w', [HChar]), !
    ;
        % Present but misplaced: Yellow
        HCode = 1, ansi_format([bold,fg(yellow)], '~w', [HChar]), !
    ;
        % Mismatch: Red
        ansi_format([bold,fg(red)], '~w', [HChar])
    ),
    % Recursive call for the rest
    displayHint(TChars, TCodes).