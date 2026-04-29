/**
 * Logic Programming Project.
 * Implementation of various logic predicates for data analysis and word puzzles.
 * @file proj.pl
 * @author ist1118656 José Conceição
 */

:- style_check(-discontiguous). % Disable discontiguous predicate warnings
:- set_prolog_flag(answer_write_options, [max_depth(0)]). % Display full lists
:- ['auxiliaryCode.pl']. % Provided auxiliary file
:- ['bd_students.pl']. % Provided database file
:- ['word_lists.pl']. % Provided word lists file

% ----------------------------------- 3.3 ---------------------------------------

/**
 * Calculates the arithmetic mean of a list of values.
 * @param ValueList List of values to be averaged.
 * @param Mean The resulting arithmetic mean.
 */

% Base case: Empty list
mean([], 0) :- !.

% General case
mean(ValueList, Mean) :-
    % Calculate the sum of elements
    sum_list(ValueList, Sum),
    % Calculate the number of elements
    length(ValueList, NumElements),
    % Calculate the raw mean
    RawMean is Sum / NumElements,
    % Round the result
    roundTo(RawMean, Mean).

% ----------

/**
 * Calculates the average grade of students within a given age range.
 * @param MinAge Minimum age (exclusive).
 * @param MaxAge Maximum age (inclusive).
 * @param Average The average grade of the students in the specified range.
 */
averageGradeByAge(MinAge, MaxAge, Average) :-
    % Find all grades of students matching the condition
    findall(ExamGrade,
        (
            % Find student ID and age
            student(Id, Age, _),
            % Verify if age is within the range
            Age > MinAge, Age =< MaxAge,
            % Get the grade
            exam(Id, ExamGrade)
        ),
        % GradeList will be unified with the list of grades
        GradeList
    ),
    % Calculate the average
    mean(GradeList, Average).

% ----------

/**
 * Calculates the average attendance percentage for students of a given gender.
 * @param Gender Student gender.
 * @param MeanAttendance Average attendance percentage.
 */
attendanceByGender(Gender, MeanAttendance) :-
    % Find all attendance percentages for students of the specified gender
    findall(ClassAttendance,
        (
            % Find student ID and gender
            student(Id, _, StudentGender),
            % Confirm gender
            StudentGender = Gender,
            % Get attendance percentage
            activity(Id, _, _, ClassAttendance)
        ),
        % AttendanceList will be unified with the list of percentages
        AttendanceList
    ),
    % Calculate the average attendance
    mean(AttendanceList, MeanAttendance).

% ----------

/**
 * Identifies students with poor health habits (low sleep, low exercise, low mental health, poor diet).
 * @param SleepHours Sleep hour threshold.
 * @param Exercise Exercise score threshold.
 * @param MentalHealth Mental health score threshold.
 * @param StudentList Sorted list of student IDs meeting the criteria.
 */
healthAlert(SleepHours, Exercise, MentalHealth, StudentList) :-
    % Find all student IDs matching the conditions
    findall(Id,
        (
            % Find student health data
            health(Id, SleepH, FoodQuality, PhysicalExercise, MentalH),
            % Verify if all conditions are met
            FoodQuality = 'poor',
            SleepH < SleepHours,
            PhysicalExercise < Exercise,
            MentalH < MentalHealth
        ),
        % StudentList will be unified with the list of IDs
        StudentList
    ).

% ----------

/**
 * Calculates the probability of a student having high grades given high screen time.
 * @param ScreenHours Screen time threshold.
 * @param Grade Grade threshold.
 * @param Probability Resulting probability.
 */
probScreenHighGrades(ScreenHours, Grade, Probability) :-
    % Find the number of students with high screen time
    
    % Find IDs of students matching the condition
    findall(Id,
        (
            % Get student screen time
            activity(Id, _, ScreenH, _),
            % Check threshold
            ScreenH > ScreenHours
        ),
        % List of students with high screen time
        HighScreenStudentList
    ),
    % Determine the size of the list
    length(HighScreenStudentList, NumHighScreenStudents),
    
    % Find students with high screen time AND high grades

    % Find IDs of students matching both conditions
    findall(Id,
        (
            % Get screen time
            activity(Id, _, ScreenH, _),
            % Check threshold
            ScreenH > ScreenHours,
            % Get grade
            exam(Id, ExamGrade),
            % Check grade threshold
            ExamGrade > Grade
        ),
        % List of students meeting both criteria
        HighScreenHighGradeStudentList
    ),
    % Determine the size of the list
    length(HighScreenHighGradeStudentList, NumHighScreenHighGradeStudents),

    % Determine the probability
    (
        % Ensure the denominator is not zero
        NumHighScreenStudents > 0 ->
        % Calculate raw probability
        ProbWithoutRounding is NumHighScreenHighGradeStudents / NumHighScreenStudents
        ;
        % Default to 0
        ProbWithoutRounding = 0
    ),
    % Round the result
    roundTo(ProbWithoutRounding, Probability).

% ----------

/**
 * Subtracts a value from all elements in a list.
 * @param List Original list.
 * @param Value Value to subtract.
 * @param Result Resulting list.
 */
subtractValueFromList(List, Value, Result) :-
    % Using maplist/3
    maplist(rule_subtractValue(Value), List, Result).

/**
 * Auxiliary predicate to subtract a value from a single element.
 * @param Value Value to subtract.
 * @param H Input value.
 * @param NewElement Output value.
 */
rule_subtractValue(Value, H, NewElement) :-
    NewElement is H - Value.

% ----------

/**
 * Sums the squares of all elements in a list.
 * @param List List of values.
 * @param Result Resulting sum of squares.
 */
sumSquares([], 0).

sumSquares(List, Result) :-
    sumSquares(List, Result, 0).

sumSquares([H | T], Result, Sum) :-
    Square is H * H,
    Sum1 is Sum + Square,
    % Proceed to next element
    sumSquares(T, Result, Sum1).

sumSquares([], Result, Result).

% ----------

/**
 * Calculates the dot product of two lists.
 * @param List1 First list.
 * @param List2 Second list.
 * @param Result Resulting dot product.
 */
dotProduct([], [], 0) :- !.

dotProduct(List1, List2, Result) :-
    % Verify lists have the same size
    length(List1, Size1), length(List2, Size2),
    Size1 == Size2,
    % Use accumulator
    dotProduct(List1, List2, Result, 0).

dotProduct([H1 | T1], [H2 | T2], Result, Sum) :-
    % Update accumulator
    Multiplication is H1 * H2,
    Sum1 is Sum + Multiplication,
    % Proceed to next position
    dotProduct(T1, T2, Result, Sum1).

dotProduct([], [], Result, Result).

% ----------

/**
 * Calculates the Pearson correlation between two lists of factors.
 * @param List1 First factor list.
 * @param List2 Second factor list.
 * @param Result Resulting correlation value.
 */
correlation(List1, List2, Result) :-
    % Calculate averages
    mean(List1, Mean1),
    mean(List2, Mean2),
    % Get normalized lists (value - average)
    subtractValueFromList(List1, Mean1, NewList1),
    subtractValueFromList(List2, Mean2, NewList2),

    % Numerator: dot product of normalized lists
    dotProduct(NewList1, NewList2, Numerator),

    % Denominator: product of square roots of sums of squares
    sumSquares(NewList1, SquaresNewList1),
    sumSquares(NewList2, SquaresNewList2),
    Root1 is SquaresNewList1^0.5,
    Root2 is SquaresNewList2^0.5,
    Denominator is Root1 * Root2,

    % Complete expression
    roundTo(Numerator / Denominator, Result).

% ----------------------------------- 4.2 ---------------------------------------

/**
 * Calculates the number of characters in a word.
 * @param Word Input word.
 * @param Size Resulting character count.
 */
wordSize(Word, Size) :-
    % Convert word to list of characters
    string_chars(Word, CharList),
    % Get length of the character list
    length(CharList, Size).

% ----------

/**
 * Verifies if two words have the same length and returns their character lists.
 * @param Word1 First word.
 * @param Word2 Second word.
 * @param Word1Chars List of characters of Word1.
 * @param Word2Chars List of characters of Word2.
 */
verifyAndCalculate(Word1, Word2, Word1Chars, Word2Chars) :-
    % Get character lists
    string_chars(Word1, Word1Chars),
    string_chars(Word2, Word2Chars),
    % Get lengths
    length(Word1Chars, Size1),
    length(Word2Chars, Size2),

    % Verify equality of lengths
    Size1 == Size2.

% ----------

/**
 * Counts the number of words of length N in a given word list.
 * @param Id Word list identifier.
 * @param N Target length.
 * @param Count Resulting count.
 */
countN(Id, N, Count) :-
    % Get word list
    word_list(Id, WordList),
    % Filter list by size
    verifyWordSizeInList(WordList, N, SizeWordList),
    % Count
    length(SizeWordList, Count).

/**
 * Filters words in a list by their length.
 * @param WordList Original list of words.
 * @param Size Target length.
 * @param SizeWordList Resulting filtered list.
 */
verifyWordSizeInList(WordList, Size, SizeWordList) :-
    % Find all matching words
    findall(Word, 
        (
            % Member of the list
            member(Word, WordList),
            % Check length
            wordSize(Word, WordLength),
            Size == WordLength
        ),
        SizeWordList
    ).

% ----------

/**
 * Counts words in a list starting with a specific character.
 * @param Id Word list identifier.
 * @param C Target character.
 * @param Count Resulting count.
 */
countC(Id, C, Count) :-
    % Get word list
    word_list(Id, WordList),
    % Filter list by starting character
    verifyCharInWordList(WordList, C, CharWordList),
    % Count
    length(CharWordList, Count).

/**
 * Filters words in a list that start with a specific character.
 * @param WordList Original list of words.
 * @param Char Target starting character.
 * @param CharWordList Resulting filtered list.
 */
verifyCharInWordList(WordList, Char, CharWordList) :-
    % Find all matching words
    findall(Word,
        (
            % Member of the list
            member(Word, WordList),
            % Get first character
            string_chars(Word, [H | _]),
            % Compare with target character
            H == Char
        ),
        CharWordList
    ).

% ----------

/**
 * Deletes the first occurrence of an element in a list.
 * @param Element Element to delete.
 * @param List1 Original list.
 * @param List2 Resulting list.
 */

% Base case: Empty list
deleteElement(_, [], []) :- !.

% Case where head matches Element
deleteElement(Element, [H | T], T) :-
    H == Element,
    !. % Ensure uniqueness of the solution

% Case where head does not match
deleteElement(Element, [H | T], [H | TResult]) :-
    H \= Element,
    % Proceed to next element
    deleteElement(Element, T, TResult).

% ----------

/**
 * Generates a sorted list of character-position tuples for a word.
 * @param Word Input word.
 * @param Positions Resulting sorted list of (Character, Position) tuples.
 */
wordPositions(Word, Positions) :-
    % Convert word to character list
    string_chars(Word, CharList),
    wordPositions(CharList, [], 0, Positions).

% Base case: Processed all characters
wordPositions([], UnsortedPositions, _, Positions) :-
    % Sort the accumulated list
    sort(UnsortedPositions, Positions).

% Recursive step
wordPositions([H | T], UnsortedPositions, Position, Positions) :-
    Position1 is Position + 1,
    % Add tuple to accumulator
    wordPositions(T, [(H, Position1) | UnsortedPositions], Position1, Positions).

% ----------

/**
 * Compares two words character by character and generates a hint list.
 * A 2 is assigned if characters match at the same position, 0 otherwise.
 * @param Word1 Target word.
 * @param Word2 Guess word.
 * @param Hint Resulting hint list.
 */
hint1(Word1, Word2, Hint) :-
    % Verify word lengths and get character lists
    verifyAndCalculate(Word1, Word2, CharList1, CharList2),
    % Map characters to hint codes
    maplist(ruleHint1, CharList1, CharList2, Hint).

/**
 * Auxiliary rule for hint1 logic.
 * @param Char1 Character from the first word.
 * @param Char2 Character from the second word.
 * @param Code Resulting hint (2 for match, 0 for mismatch).
 */

% Characters match
ruleHint1(Char, Char, 2) :- !.

% Characters do not match
ruleHint1(Char1, Char2, 0) :-
    Char1 \= Char2.

% ----------

/**
 * Compares two words and generates a hint list (2 for exact match, 1 for presence, 0 otherwise).
 * @param Word1 Target word.
 * @param Word2 Guess word.
 * @param Hint Resulting hint list.
 */
hint2(Word1, Word2, Hint) :-
    % Verify lengths and get character lists
    verifyAndCalculate(Word1, Word2, CharList1, CharList2),
    % Map lists using CharList1 as a fixed context
    maplist(ruleFixedHint2(CharList1), CharList1, CharList2, Hint).

/**
 * Auxiliary rule for hint2 logic.
 */
ruleHint2(Char1, Char2, CharList1, Code) :-
    (
        % Exact match
        ((Char1 == Char2) -> (Code = 2));
        % Presence in target word but different position
        (Char1 \= Char2 , member(Char2, CharList1) -> Code = 1);
        % Character not present in target word
        Code = 0
    ).

/**
 * Helper to fix the context argument for maplist in hint2.
 */
ruleFixedHint2(CharList1, Char1, Char2, Code) :-
    ruleHint2(Char1, Char2, CharList1, Code).


% ----------

/**
 * Generates a Wordle-style hint list (2 for exact match, 1 for misplaced, 0 for mismatch).
 * @param Word1 Target word.
 * @param Word2 Guess word.
 * @param Hint Resulting hint list.
 */
hint3(Word1, Word2, Hint) :-
    % Get character lists
    verifyAndCalculate(Word1, Word2, CharList1, CharList2), 
    
    % Get character frequencies in target word
    listFrequencies(CharList1, Frequencies),

    % Get initial exact matches (hint1)
    hint1(Word1, Word2, Hint1),
    
    % Deduct exact matches from frequencies
    eliminateOccurrences(Hint1, CharList1, Frequencies, NewFrequencies),

    % Assign 1s for misplaced characters based on remaining frequencies
    refineZeros(Hint1, CharList2, NewFrequencies, Hint).

% --- Auxiliary Predicates ---

/**
 * Calculates the frequency of each character in a list.
 * @param List Input list.
 * @param Frequencies Resulting list of (Character, Frequency) tuples.
 */
listFrequencies([], []).

listFrequencies([H | T], [(H, Occurrences) | Tail]) :-
    % Count occurrences of H in the current tail
    include(=(H), T, ListWithoutH),
    length(ListWithoutH, OccurrencesInT),
    % Add the current H
    Occurrences is OccurrencesInT + 1,

    % Exclude all occurrences of H from next iteration
    exclude(=(H), T, Rest),

    % Recurse for the rest of the list
    listFrequencies(Rest, Tail).

/**
 * Decrements the frequency count for a specific character.
 * @param Char Target character.
 * @param OriginalFrequencyList Input frequency list.
 * @param NewFrequencyList Output frequency list.
 */
reduceFrequency(Char, [(Char, Freq) | T], [(Char, NFreq) | T]) :-
    NFreq is Freq - 1,
    % Ensure no negative frequencies
    NFreq >= 0,
    !.

reduceFrequency(Char, [H | T], [H | Rest]) :-
    reduceFrequency(Char, T, Rest).

/**
 * Iterates over the initial hint list and reduces frequencies for exact matches.
 * @param Hint1 Initial hint list (2s and 0s).
 * @param CharList Target character list.
 * @param Freqs Input frequencies.
 * @param NFreqs Output frequencies.
 */
eliminateOccurrences([], [], Freqs, Freqs).

% Case: Exact match (2)
eliminateOccurrences([2 | THints], [Char | TCharList], Freqs, NFreqs) :-
    reduceFrequency(Char, Freqs, TempFreqs),
    eliminateOccurrences(THints, TCharList, TempFreqs, NFreqs).

% Case: Mismatch (0)
eliminateOccurrences([0 | THints], [_ | TCharList], Freqs, NFreqs) :-
    eliminateOccurrences(THints, TCharList, Freqs, NFreqs).

/**
 * Refines the initial hint list by marking misplaced characters as 1.
 * @param Hint1 Initial hint list.
 * @param CharList2 Guess character list.
 * @param Freqs Current available frequencies.
 * @param Hint Final refined hint list.
 */
refineZeros([], [], _, []).

% Case: Previous exact match remains 2
refineZeros([2 | THint1], [_ | TL2], Freqs, [2 | THint]) :-
    refineZeros(THint1, TL2, Freqs, THint).

% Case: Try to convert 0 to 1 if character frequency is available
refineZeros([0 | THint1], [Char | TL2], Freqs, [1 | THint]) :-
    reduceFrequency(Char, Freqs, TempFreqs),
    !, % Successfully converted to 1
    refineZeros(THint1, TL2, TempFreqs, THint).

% Case: Mismatch remains 0 (frequency exhausted)
refineZeros([0 | THint1], [_ | TL2], Freqs, [0 | THint]) :-
    refineZeros(THint1, TL2, Freqs, THint).

% ----------------------------------- 5.2 ---------------------------------------

/**
 * Computes all possible valid movie schedules based on restrictions.
 * @param MovieList List of movies to see.
 * @param RestrictionList List of scheduling constraints.
 * @param ScheduleList Sorted list of all valid schedules.
 */
movieMarathon(MovieList, RestrictionList, ScheduleList) :-
    % setof collects all unique valid schedules
    setof(Schedule,
        generateSchedule(MovieList, RestrictionList, Schedule),
        ScheduleList
    ),
    !.

% Return empty list if no valid schedule exists
movieMarathon(_, _, []).

% --- Auxiliary Predicates ---

/**
 * Generates a valid movie schedule satisfying all restrictions.
 * @param MovieList List of movies.
 * @param RestrictionList List of constraints.
 * @param Schedule Resulting valid schedule.
 */
generateSchedule(MovieList, RestrictionList, Schedule) :-
    % Pad list to 7 sessions (4 Saturday + 3 Sunday)
    completeList(MovieList, 7, 'empty', FullMovieList),

    % Generate a possible permutation
    permutation(FullMovieList, Schedule),

    % Verify constraints
    verifyRestrictions(RestrictionList, Schedule).

/**
 * Verifies if a schedule satisfies all given restrictions.
 * @param Restrictions List of constraints.
 * @param Schedule Schedule to validate.
 */
verifyRestrictions([], _).

verifyRestrictions([H | T], Schedule) :-
    satisfiesRestriction(H, Schedule),
    verifyRestrictions(T, Schedule).

/**
 * Validates a single scheduling restriction.
 */

% Terror movies only in sessions 3, 4, or 7
satisfiesRestriction(horror(Movie), Schedule) :-
    nth1(Session, Schedule, Movie),
    member(Session, [3, 4, 7]).

% Specific movie in a specific session
satisfiesRestriction(onlyAt(Movie, Session), Schedule) :-
    nth1(Session, Schedule, Movie).

% Movie cannot be in a specific session
satisfiesRestriction(neverAt(Movie, Session), Schedule) :-
    nth1(PlacedSession, Schedule, Movie),
    PlacedSession \= Session.

% Two movies must be consecutive and on the same day
satisfiesRestriction(followedBy(Movie1, Movie2), Schedule) :-
    nth1(Session1, Schedule, Movie1),
    nth1(Session2, Schedule, Movie2),
    Session2 =:= Session1 + 1,
    % Cannot span across Saturday (session 4) and Sunday (session 5)
    Session1 \= 4.

% Two movies cannot be consecutive (unless they span across different days)
satisfiesRestriction(notFollowedBy(Movie1, Movie2), Schedule) :-
    nth1(Session1, Schedule, Movie1),
    nth1(Session2, Schedule, Movie2),
    Distance is abs(Session1 - Session2),
    (
        Distance > 1;
        % Consecutive sessions are allowed if on different days
        (Session1 == 4, Session2 == 5);
        (Session1 == 5, Session2 == 4)
    ).

% Movie1 must be shown before Movie2
satisfiesRestriction(before(Movie1, Movie2), Schedule) :-
    nth1(Session1, Schedule, Movie1),
    nth1(Session2, Schedule, Movie2),
    Session1 < Session2.

/**
 * Pads a list with a specific value until it reaches the target size.
 * @param List Original list.
 * @param Size Target size.
 * @param Value Padding value.
 * @param Result Resulting padded list.
 */
completeList(List, Size, _, List) :-
    length(List, Size),
    !.

completeList(List, Size, Value, Result) :-
    length(List, L),
    L < Size,
    append(List, [Value], NewList),
    completeList(NewList, Size, Value, Result).