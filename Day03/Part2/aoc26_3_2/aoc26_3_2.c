#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

bool includes(int* arr, int size, int value);

int main() {
	// Open the input file for reading
	const char* filename = "input.txt";
	FILE* fp = fopen(filename, "r");
	if (fp == NULL) {
		printf("can't open file %s!\n", filename);
		return 1;
	}

	int linesLengths[200];	// Stores the count of '#' characters per line
	int c;					// Must be int so EOF can be distinguished from character values
	int lineIndex = 0;		// Current line index
	int numberOfLines = 0;	// Total number of lines in the file
	int charIndex = 0;		// Current column index within a line
	int elementIndex = 0;	// Count of '#' characters found in the current line

	// First pass: count '#' characters per line
	while ((c = fgetc(fp)) != EOF) {
		if (c == '\n') {
			linesLengths[lineIndex] = elementIndex;
			lineIndex++;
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

	// Handle the last line if the file does not end with a trailing '\n'
	if (charIndex > 0) {
		linesLengths[lineIndex] = elementIndex;
		lineIndex++;
	}
	numberOfLines = lineIndex;

	// Allocate array to store column indices of '#' for each row
	int** hashes = malloc(sizeof(int*) * numberOfLines);
	if (hashes == NULL) {
		fclose(fp);
		return 1;
	}
	for (int i = 0; i < numberOfLines; i++) {
		hashes[i] = malloc(sizeof(int) * linesLengths[i]);
	}

	// Rewind file pointer to the start for the second pass
	rewind(fp);
	lineIndex = 0;
	charIndex = 0;
	elementIndex = 0;

	// Second pass: store the column positions of '#' characters
	while ((c = fgetc(fp)) != EOF) {
		if (c == '\n') {
			lineIndex++;
			charIndex = 0;
			elementIndex = 0;
		}
		else {
			if (c == '#') {
				hashes[lineIndex][elementIndex] = charIndex;
				elementIndex++;
			}
			charIndex++;
		}
	}
	if (charIndex > 0) {
		lineIndex++;
	}

	fclose(fp);

	int numberOfFindings = 0;

	// Iterate over all ordered pairs of distinct '#' points P1 = (px1, y1) and P2 = (px2, y2)
	for (int y1 = 0; y1 < numberOfLines; y1++) {
		for (int x1 = 0; x1 < linesLengths[y1]; x1++) {
			int px1 = hashes[y1][x1];

			for (int y2 = 0; y2 < numberOfLines; y2++) {
				for (int x2 = 0; x2 < linesLengths[y2]; x2++) {
					int px2 = hashes[y2][x2];

					// Skip identical points
					if (y1 == y2 && px1 == px2) {
						continue;
					}

					// Edge vector from P1 to P2
					int dx = px2 - px1;
					int dy = y2 - y1;

					// Rotate vector (dx, dy) by 90 degrees to (-dy, dx) to get adjacent vertices P3 and P4
					int x3 = px2 - dy;
					int y3 = y2 + dx;

					int x4 = px1 - dy;
					int y4 = y1 + dx;

					// Grid is square (numberOfLines x numberOfLines), so both x and y must stay within [0, numberOfLines - 1]
					if (x3 < 0 || x3 >= numberOfLines || y3 < 0 || y3 >= numberOfLines ||
						x4 < 0 || x4 >= numberOfLines || y4 < 0 || y4 >= numberOfLines) {
						continue;
					}

					// Check if both remaining corners contain '#'
					if (includes(hashes[y3], linesLengths[y3], x3) && includes(hashes[y4], linesLengths[y4], x4)) {
						numberOfFindings++;
					}
				}
			}
		}
	}

	// Each square is visited once for each of its 4 directed edges
	numberOfFindings /= 4;

	// Free heap-allocated memory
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
		if (arr[i] > value) {
			return false;
		}
	}
	return false;
}