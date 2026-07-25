#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "icg.h"


int tempCount = 0;


char* newTemp()
{
    char *temp = (char*)malloc(20);

    sprintf(temp,"t%d",tempCount++);

    return temp;
}



void generateExpressionCode(
    char *result,
    char *arg1,
    char operator,
    char *arg2
)
{
    printf("Intermediate Code: %s = %s %c %s\n",
           result,
           arg1,
           operator,
           arg2);
}



void generateAssignmentCode(
    char *variable,
    char *value
)
{
    printf("Intermediate Code: %s = %s\n",
           variable,
           value);
}