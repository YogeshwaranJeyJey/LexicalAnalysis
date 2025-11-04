%{
#include <stdio.h>
#include <stdlib.h>

#define NUMBER 258
#define PLUS 259
#define MINUS 260
#define MULT 261
#define DIV 262
%}
 
%%
[0-9]+      { printf("NUMBER(%s)\n", yytext); }
"+"         { printf("PLUS\n"); }
"-"         { printf("MINUS\n"); }
"*"         { printf("MULT\n"); }
"/"         { printf("DIV\n"); }
[ \t\n]     {}
.           { printf("UNKNOWN(%s)\n", yytext); }
%%
 
int yywrap() { return 1; }