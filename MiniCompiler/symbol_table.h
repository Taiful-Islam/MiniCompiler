#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

#define MAX_SYMBOLS 100

typedef struct
{
    char name[50];
    char type[20];
} Symbol;

void insertSymbol(char name[], char type[]);
int searchSymbol(char name[]);
void displaySymbolTable();

#endif