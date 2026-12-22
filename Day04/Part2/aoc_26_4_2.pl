% read lines from input.txt and join them into one giant barcode
% - open File
% - read all lines
% - return cleaned Lines
read_lines(File, Lines) :-
    open(File, read, Stream),
    % read all lines from the stream recursively
    read_stream_lines(Stream, RawLines),
    close(Stream),
    % remove any empty lines from the list
    exclude(==(""), RawLines, Lines).

% base case: stop when EOF is reached
read_stream_lines(Stream, []) :-
    % check if there is no more data left in the stream
    at_end_of_stream(Stream),
    % if EOF don't go into recursion
    !.

% Read one line and continue with rest.
read_stream_lines(Stream, [Trimmed|Rest]) :-
    % read the current line as a string (without newline)
    read_line_to_string(Stream, Line),
    % trim leading/trailing spaces and whitespace
    normalize_space(string(Trimmed), Line),
    % recursively read the rest
    read_stream_lines(Stream, Rest).

% join all barcode lines into one single string (removing newlines)
join_lines(Lines, GiantBarcode) :-
    % combine all lines into a single string with no separator
    atomics_to_string(Lines, "", GiantBarcode).

% load all barcode lines, merge into one barcode, and find minimum instructions
solve_file(File, MinP) :-
    read_lines(File, Lines),
    join_lines(Lines, GiantBarcode),
    min_period(GiantBarcode, MinP).

main :-
    solve_file('input.txt', MinP),
    % print out the result
    writeln(MinP).

% -----
% 1. Check if two characters are compatible ('?' matches anything)
% -----
% a question mark '?' is compatible with any character
compatible('?', _).

% any character is compatible with a question mark '?'
compatible(_, '?').

% two characters are compatible if they are the same <Color>
compatible(Color, Color) :-
    % ...and that character is not a question mark
    Color \== '?'.

% -----
% 2. Attach an index (0, 1, 2, ...) to each character in a list
% because the list in Prolog itself does not have position numbers,
% and in this task we need to know where each character is in the barcode.
% -----
index_list(List, Pairs) :-
    index_helper(List, 0, Pairs). % starting with Index = 0.

% base case: an empty list produces an empty list of pairs
index_helper([], _, []).

% take the first Char and wrap it in i(Index, Char)
index_helper([Char|Rest], Index, [i(Index, Char)|RestPairs]) :-
    % increment the index by 1 for the next character
    NextIndex is Index + 1,
    % recursion
    index_helper(Rest, NextIndex, RestPairs).

% -----
% 3. Check that no two characters with the same (Index mod P) conflict
% using a slot table (array) so one giant barcode finishes quickly
% -----
valid_period(Pairs, P) :-
    % create an array of size P to hold the first known color for each slot
    length(EmptySlots, P),
    maplist(=('?'), EmptySlots),
    Slots =.. [slots|EmptySlots],
    % check every indexed character against its repeating slot
    check_pairs(Pairs, P, Slots).

% base case: all characters fit without any conflict
check_pairs([], _, _).

% check one character and continue with the rest
check_pairs([i(Index, Char)|Rest], P, Slots) :-
    % compute which slot (0 .. P-1) this position lands in
    SlotIndex is (Index mod P) + 1,
    % read the color currently stored in that slot
    arg(SlotIndex, Slots, CurrentColor),
    % check if the new character fits with what is already in the slot
    (   Char == '?' ->
        % '?' never causes a conflict, keep the slot as-is
        NextSlots = Slots
    ;   CurrentColor == '?' ->
        % first known color for this slot: store it in a copy of Slots
        Slots =.. [slots|List],
        replace_nth(List, SlotIndex, Char, NewList),
        NextSlots =.. [slots|NewList]
    ;   % both are known colors: they must match
        compatible(CurrentColor, Char),
        NextSlots = Slots
    ),
    % recursion
    check_pairs(Rest, P, NextSlots).

% helper: replace the Nth element (1-based) in a list
replace_nth([_|T], 1, Elem, [Elem|T]) :-
    % stop after replacing the target element
    !.
replace_nth([H|T], N, Elem, [H|Rest]) :-
    N > 1,
    N1 is N - 1,
    replace_nth(T, N1, Elem, Rest).

% -----
% 4. Find the smallest valid period (minimum number of instructions) for the barcode
% -----
min_period(String, MinP) :-
    % convert the input string into a list of single-character atoms
    string_chars(String, Chars),
    % calculate the total length of the barcode
    length(Chars, Len),
    % turn the list of characters into a list of i(Index, Char) pairs
    index_list(Chars, Pairs),
    % try candidate periods MinP = 1, 2, 3, ..., Len in order
    between(1, Len, MinP),
    % check if the current candidate MinP works with no conflicts
    valid_period(Pairs, MinP),
    % stop searching as soon as the FIRST (smallest) valid MinP is found
    !.