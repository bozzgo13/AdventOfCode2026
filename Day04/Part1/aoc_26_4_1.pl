% read lines from input.txt and compute the total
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

% load all barcode lines and sum minimum instructions 
solve_file(File, Total) :-
    read_lines(File, Lines),
    solve(Lines, Total).

main :-
    solve_file('input.txt', Total),
    % print out the result
    writeln(Total).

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
% -----
valid_period(Pairs, P) :-
    % a period P is valid if it is NOT true that there exists a conflict
    \+ (
        % pick a first indexed character i(I1, C1) from Pairs
        member(i(I1, C1), Pairs),
        % pick a second indexed character i(I2, C2) from Pairs
        member(i(I2, C2), Pairs),
        % ensure we only compare distinct pairs (and avoid checking twice)
        I1 < I2,
        % compute the remainder of the first index divided by P
        R1 is I1 mod P,
        % compute the remainder of the second index divided by P
        R2 is I2 mod P,
        % check if both indices fall in the same position of the repeating pattern
        R1 =:= R2,
        % conflict! Fail if the two characters at this position are NOT compatible
        \+ compatible(C1, C2)
    % if no conflict was found, valid_period succeeds
    ).

% -----
% 4. Find the smallest valid period (minimum number of instructions) for one barcode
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

% -----
% 5. Calculate the total sum of minimum periods for a list of barcodes
% -----
% base case: an empty list of barcodes requires 0 total instructions
solve([], 0).

% take the first barcode Line and the Rest of the list
solve([Line|Rest], Total) :-
    % Find the minimum number of instructions P for the first barcode
    min_period(Line, P),
    % Recursively calculate the total for the rest of the barcodes
    solve(Rest, RestTotal),
    % Add P to RestTotal to get the final Total
    Total is P + RestTotal.