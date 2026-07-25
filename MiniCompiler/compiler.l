%{
#include "compiler.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
%}


DIGIT      [0-9]
LETTER     [a-zA-Z]
ID         {LETTER}({LETTER}|{DIGIT})*


%%


"int"           { return INT; }
"float"         { return FLOAT; }

"if"            { return IF; }
"else"          { return ELSE; }
"while"         { return WHILE; }

"print"         { return PRINT; }


"=="            { return EQ; }
">="            { return GE; }
"<="            { return LE; }

">"             { return '>'; }
"<"             { return '<'; }


{DIGIT}+        {
                    yylval.num = atoi(yytext);
                    return NUMBER;
                }


{ID}            {
                    yylval.str = strdup(yytext);
                    return IDENTIFIER;
                }


"+"             { return '+'; }
"-"             { return '-'; }
"*"             { return '*'; }
"/"             { return '/'; }

"="             { return '='; }


";"             { return ';'; }

"("             { return '('; }
")"             { return ')'; }

"{"             { return '{'; }
"}"             { return '}'; }


"//".*          ;


[ \t\r\n]+      ;


.               {
                    printf("Unknown character: %s\n",yytext);
                }


%%


int yywrap()
{
    return 1;
}