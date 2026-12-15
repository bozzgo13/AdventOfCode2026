#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

bool includes(int* arr, int size, int value);
int main() {

	//file read
	char* filename = "input.txt";
    FILE* fp = fopen(filename, "r");
    if (fp == NULL) {
        printf("can't open file %s!", filename);
        return 1;
    }

	int linesLengths[200];	// array of integers to store the length of each line

    int c;
	int lineIdex = 0;		// index of the current line
	int numberOfLines = 0;	// number of lines in a file
	int charIndex = 0;		// position of a character in a line
	int elementIndex = 0;	// number of '#' characters in a line

	while ((c = fgetc(fp)) != EOF) {
		if (c == '\n') {
			linesLengths[lineIdex] = elementIndex; // store the lengths of each line in a separate array
			lineIdex++;
			charIndex = 0;
			elementIndex = 0;
		}
		else {
			if (c == '#') {
				elementIndex++;
			}
			charIndex++;
		}
	}

	// If last line was not terminated with '\n', but contained characters, store its length as well
	if (charIndex > 0) {
		linesLengths[lineIdex] = elementIndex;
		lineIdex++;
	}
	numberOfLines = lineIdex;

    int** hashes = NULL;
	hashes = malloc(sizeof(int*) * numberOfLines);
	for (int i = 0; i < numberOfLines; i++) {
		hashes[i] = malloc(sizeof(int) * linesLengths[i]);
	}
	
	rewind(fp); // Reset the file pointer to the beginning of the file
	lineIdex = 0;
	charIndex = 0;
	elementIndex = 0;
	// Read the file again and store the positions of '#' characters in the hashes array
	while ((c = fgetc(fp)) != EOF) {
		if (c == '\n') {
			lineIdex++;
			charIndex = 0;
			elementIndex = 0;
		}
		else {
			if (c == '#') {
				hashes[lineIdex][elementIndex] = charIndex;
				elementIndex++;
			}
			charIndex++;
		}
	}
	if (charIndex > 0) {
		lineIdex++;
	}

	fclose(fp);

	int numberOfFindings = 0;

	for (int j = 0; j < lineIdex; j++)
	{
		for (int k = 0; k < linesLengths[j]-1; k++)
		{
			for (int m = k+1; m < linesLengths[j]; m++)
			{
				int diff = hashes[j][m] - hashes[j][k];
				//quick test: are we out of bounds with the next hashes[j+diff] line?
				if (j + diff >= numberOfLines)
				{
					continue;
				}
				//the question is do we have the same numbers in hashes[j+diff] to have a square?
				if (includes(hashes[j + diff], linesLengths[j + diff], hashes[j][k]) && includes(hashes[j + diff], linesLengths[j + diff], hashes[j][m]))
				{
					numberOfFindings++;
				}
			}
		}
	}

	// Free allocated memory
	for (int i = 0; i < numberOfLines; i++) {
		free(hashes[i]);
	}
	free(hashes);
    
	printf("Number of squares found: %d\n", numberOfFindings);
	return 0;
}

bool includes(int* arr, int size, int value) {
	for (int i = 0; i < size; i++) {
		if (arr[i] == value) {
			return true;
		}
	}
	return false;
}

 