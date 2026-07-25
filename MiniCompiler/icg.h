#ifndef ICG_H
#define ICG_H


char* newTemp();


void generateExpressionCode(
    char *result,
    char *arg1,
    char operator,
    char *arg2
);


void generateAssignmentCode(
    char *variable,
    char *value
);


#endif