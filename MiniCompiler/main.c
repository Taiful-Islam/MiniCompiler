#include <stdio.h>

#include "compiler.tab.h"
#include "parse_tree.h"
#include "symbol_table.h"
#include "icg.h"

extern Node *root;

int yyparse();

int main()
{
    printf("Mini Compiler Started...\n\n");


    yyparse();


    printf("\n");

    displaySymbolTable();


    FILE *fp = fopen("parse_tree.dot", "w");

    if(fp == NULL)
    {
        printf("Cannot create parse tree file\n");
        return 1;
    }


    fprintf(fp,"digraph ParseTree{\n");


    if(root != NULL)
    {
        generateDot(root, fp);
    }


    fprintf(fp,"}\n");


    fclose(fp);


    printf("\nParse Tree Generated.\n");


    printf("Parsing Completed.\n");


    return 0;
}