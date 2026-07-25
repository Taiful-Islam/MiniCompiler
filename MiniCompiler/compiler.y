%code requires {
#include "parse_tree.h"
}


%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "parse_tree.h"
#include "symbol_table.h"
#include "icg.h"


Node *root;


void yyerror(const char *s);
int yylex();

%}



%union
{
    int num;
    char *str;
    Node *node;
}



%token INT FLOAT IF ELSE WHILE PRINT

%token EQ GE LE

%token <str> IDENTIFIER
%token <num> NUMBER


%type <node> program statements statement declaration assignment
%type <str> expression


%left '+' '-'
%left '*' '/'
%left '>' '<' EQ GE LE



%%



program:

    statements
    {
        root=createNode("Program");
        addChild(root,$1);
    }

;



statements:

    statements statement
    {
        $$=createNode("Statements");

        addChild($$,$1);
        addChild($$,$2);
    }


    |

    statement
    {
        $$=createNode("Statements");

        addChild($$,$1);
    }

;



statement:


    declaration
    {
        $$=$1;
    }


    |

    assignment
    {
        $$=$1;
    }


    |

    print_stmt
    {
        $$=createNode("Print");
    }


    |

    if_statement
    {
        $$=createNode("If");
    }


    |

    while_statement
    {
        $$=createNode("While");
    }

;





/* Declaration */


declaration:


INT IDENTIFIER ';'

{

insertSymbol($2,"int");


printf("Integer Declaration : %s\n",$2);



$$=createNode("Declaration");


addChild(
    $$,
    createNode($2)
);



free($2);

}



|

FLOAT IDENTIFIER ';'

{

insertSymbol($2,"float");


printf("Float Declaration : %s\n",$2);



$$=createNode("Declaration");


addChild(
    $$,
    createNode($2)
);



free($2);

}

;





/* Assignment */


assignment:


IDENTIFIER '=' expression ';'

{


if(searchSymbol($1)==-1)
{

printf(
"Semantic Error: Variable '%s' is not declared.\n",
$1);

}

else
{


generateAssignmentCode(
$1,
$3
);


printf(
"Assignment Statement : %s\n",
$1);

}



$$=createNode("Assignment");


addChild(
$$,
createNode($1)
);


addChild(
$$,
createNode($3)
);



free($1);
free($3);


}

;






/* Expression */


expression:


expression '+' expression

{

char *temp=newTemp();


generateExpressionCode(
temp,
$1,
'+',
$3
);


$$=temp;

}



|

expression '-' expression

{

char *temp=newTemp();


generateExpressionCode(
temp,
$1,
'-',
$3
);


$$=temp;

}



|

expression '*' expression

{

char *temp=newTemp();


generateExpressionCode(
temp,
$1,
'*',
$3
);


$$=temp;

}



|

expression '/' expression

{

char *temp=newTemp();


generateExpressionCode(
temp,
$1,
'/',
$3
);


$$=temp;

}



|

'(' expression ')'

{

$$=$2;

}



|

NUMBER

{

char buffer[20];

sprintf(buffer,"%d",$1);

$$=strdup(buffer);

}



|

IDENTIFIER

{

if(searchSymbol($1)==-1)
{

printf(
"Semantic Error: Variable '%s' is not declared.\n",
$1);

}


$$=strdup($1);


free($1);

}

;




/* Condition */


condition:


expression '>' expression

{
printf("Greater Than Condition\n");
}


|

expression '<' expression

{
printf("Less Than Condition\n");
}


|

expression EQ expression

{
printf("Equal Condition\n");
}


|

expression GE expression

{
printf("Greater Equal Condition\n");
}


|

expression LE expression

{
printf("Less Equal Condition\n");
}

;






/* If Else */


if_statement:


IF '(' condition ')' '{' statements '}'

{

printf("If Statement Detected\n");

}



|

IF '(' condition ')' '{' statements '}'
ELSE '{' statements '}'

{

printf("If Else Statement Detected\n");

}

;






/* While */


while_statement:


WHILE '(' condition ')' '{' statements '}'

{

printf("While Loop Detected\n");

}

;






/* Print */


print_stmt:


PRINT '(' IDENTIFIER ')' ';'

{

if(searchSymbol($3)==-1)
{

printf(
"Semantic Error: Variable '%s' is not declared.\n",
$3);

}

else
{

printf(
"Print Statement : %s\n",
$3);

}


free($3);

}



|

PRINT '(' NUMBER ')' ';'

{

printf(
"Print Number : %d\n",
$3);

}

;



%%



void yyerror(const char *s)
{
printf("Syntax Error: %s\n",s);
}




int main()
{


printf("Mini Compiler Started...\n");


yyparse();


displaySymbolTable();




FILE *fp=fopen("parse_tree.dot","w");


fprintf(fp,"digraph ParseTree{\n");


generateDot(root,fp);


fprintf(fp,"}\n");


fclose(fp);



printf("Parse Tree Generated.\n");


printf("Parsing Completed.\n");


return 0;

}