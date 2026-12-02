The first task is pretty straightforward to solve in a high-level language where you can use hash tables and increment the count for each number you read. However, I wanted to see if I could solve it in Bash.

In C#, I'd reach for a `Dictionary<int, int>`, check if the key exists after reading each line, and if it's already there (e.g. `100`) just increment `x[100]++`. Once I'm done reading, I'd convert the dictionary to a `List<KeyValuePair<int, int>>` and sort it by value.

So my first question was whether Bash supports hash tables. The answer is yes:

* [https://stackoverflow.com/questions/1494178/how-to-define-hash-tables-in-bash](https://stackoverflow.com/questions/1494178/how-to-define-hash-tables-in-bash)
* [https://ssojet.com/dev-guides/implement-hash-table-in-shell](https://ssojet.com/dev-guides/implement-hash-table-in-shell)

Next, I needed to read a file line by line and assign each line to a variable:

* [https://stackoverflow.com/questions/10929453/read-a-file-line-by-line-assigning-the-value-to-a-variable](https://stackoverflow.com/questions/10929453/read-a-file-line-by-line-assigning-the-value-to-a-variable)

To find the top 3 most frequent numbers, I'm thinking of looping through the collection three times, finding the number with the highest count on each pass, removing it once found, and picking the next one in the following round.

Of course, there were a few "issues" or rather, challenges. Since I haven't written any Bash scripts in a long time, I had to look up basic syntax things like:

* Printing the *n*-th element from an array/associative array where both the collection and the index are variables, e.g. `"${numbers["$key"]}"`
* Doing math inside an output string, e.g. `"Found $(($n+1))"`

That said, the core idea behind the solution clicked as soon as I read the problem.

I'm also adding a few more links I ran into while reading up and working through the solution:

* [https://stackoverflow.com/questions/53134546/count-ocurrences-in-an-array-bash](https://stackoverflow.com/questions/53134546/count-ocurrences-in-an-array-bash)
* [https://stackoverflow.com/questions/1494178/how-to-define-hash-tables-in-bash](https://stackoverflow.com/questions/1494178/how-to-define-hash-tables-in-bash)
* [https://ssojet.com/dev-guides/implement-hash-table-in-shell](https://ssojet.com/dev-guides/implement-hash-table-in-shell)
* [https://www.geeksforgeeks.org/linux-unix/how-to-add-remove-an-element-to-from-the-array-in-bash/](https://www.geeksforgeeks.org/linux-unix/how-to-add-remove-an-element-to-from-the-array-in-bash/)
* [https://medium.com/@junkybirdbath/bash-associative-arrays-f0c888e63160](https://medium.com/@junkybirdbath/bash-associative-arrays-f0c888e63160)
* [https://stackabuse.com/comparing-numbers-in-bash/](https://stackabuse.com/comparing-numbers-in-bash/)
* [https://aaltoscicomp.github.io/linux-shell/arrays-inputs-here-documents/](https://aaltoscicomp.github.io/linux-shell/arrays-inputs-here-documents/)