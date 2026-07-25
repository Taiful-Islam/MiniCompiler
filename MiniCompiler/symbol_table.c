#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

Symbol table[MAX_SYMBOLS];
int count = 0;

// Insert a new symbol into the table
void insertSymbol(char name[], char type[])
{
    // Check if variable already exists
    if(searchSymbol(name) != -1)
    {
        printf("Semantic Error: Variable '%s' already declared.\n", name);
        return;
    }

    // Insert new symbol
    strcpy(table[count].name, name);
    strcpy(table[count].type, type);
    count++;
}

// Search a symbol by name
int searchSymbol(char name[])
{
    int i;

    for(i = 0; i < count; i++)
    {
        if(strcmp(table[i].name, name) == 0)
        {
            return i;
        }
    }

    return -1;
}

// Display all symbols
void displaySymbolTable()
{
    int i;

    printf("\n");
    printf("=================================\n");
    printf("         SYMBOL TABLE\n");
    printf("=================================\n");
    printf("%-15s %-10s\n", "Name", "Type");
    printf("---------------------------------\n");

    for(i = 0; i < count; i++)
    {
        printf("%-15s %-10s\n", table[i].name, table[i].type);
    }

    printf("=================================\n");
}