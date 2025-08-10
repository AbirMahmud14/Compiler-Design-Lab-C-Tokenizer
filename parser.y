%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef struct {
    char* name;
    char* kind;
    char* type;
    int line;
} Symbol;
Symbol symbol_table[1000];
int symbol_count = 0;
char* current_type = NULL;
int is_const = 0;
void add_symbol(char* name, char* kind, char* type, int line) {
    for (int i = 0; i < symbol_count; i++)
        if (strcmp(symbol_table[i].name, name) == 0) return;
    symbol_table[symbol_count].name = strdup(name);
    symbol_table[symbol_count].kind = strdup(kind);
    symbol_table[symbol_count].type = strdup(type);
    symbol_table[symbol_count].line = line;
    symbol_count++;
}
extern int yylineno;
%}

%union { char* str; }

// Token types for C language
%token <str> IDENTIFIER NUMBER STRING_LITERAL CHAR_LITERAL

// C Keywords
%token AUTO BREAK CASE CHAR CONST CONTINUE DEFAULT DO DOUBLE ELSE ENUM EXTERN FLOAT FOR GOTO IF INT LONG REGISTER RETURN SHORT SIGNED SIZEOF STATIC STRUCT SWITCH TYPEDEF UNION UNSIGNED VOID VOLATILE WHILE

// Operators
%token PLUS MINUS STAR SLASH PERCENT INCREMENT DECREMENT ASSIGN PLUS_ASSIGN MINUS_ASSIGN STAR_ASSIGN SLASH_ASSIGN PERCENT_ASSIGN
%token EQ NE LT GT LE GE AND OR NOT BITAND BITOR BITXOR BITNOT SHL SHR SHL_ASSIGN SHR_ASSIGN BITAND_ASSIGN BITOR_ASSIGN BITXOR_ASSIGN
%token ARROW DOT QUESTION COLON

// Punctuation
%token LPAREN RPAREN LBRACKET RBRACKET LBRACE RBRACE SEMICOLON COMMA HASH

// Comments and Preprocessor
%token SINGLE_LINE_COMMENT MULTI_LINE_COMMENT PREPROCESSOR_DIRECTIVE

%type <str> type_specifier

%%
program: declarations ;
declarations: /* empty */ | declarations declaration ;
declaration:
      type_specifier declarator_list SEMICOLON { is_const = 0; }
    | CONST { is_const = 1; } type_specifier declarator_list SEMICOLON { is_const = 0; }
    | function_definition
    ;
declarator_list: declarator | declarator_list COMMA declarator ;
declarator: IDENTIFIER { add_symbol($1, is_const ? "constant" : "variable", current_type, yylineno); } ;
function_definition:
    type_specifier IDENTIFIER LPAREN parameter_list RPAREN LBRACE RBRACE
    { add_symbol($2, "function", $1, yylineno); }
    ;
parameter_list: /* empty */ | parameter_declaration | parameter_list COMMA parameter_declaration ;
parameter_declaration: type_specifier IDENTIFIER { add_symbol($2, "parameter", $1, yylineno); } ;
type_specifier:
      INT    { current_type = "int"; $$ = "int"; }
    | FLOAT  { current_type = "float"; $$ = "float"; }
    | CHAR   { current_type = "char"; $$ = "char"; }
    | DOUBLE { current_type = "double"; $$ = "double"; }
    | VOID   { current_type = "void"; $$ = "void"; }
    ;
%%

int main() {
    yyparse();
    printf("\nSymbol Table:\n");
    printf("%-20s %-10s %-10s %s\n", "Symbol", "Kind", "Type", "Line");
    printf("-----------------------------------------------\n");
    for (int i = 0; i < symbol_count; i++) {
        printf("%-20s %-10s %-10s %d\n",
            symbol_table[i].name,
            symbol_table[i].kind,
            symbol_table[i].type,
            symbol_table[i].line);
    }
    return 0;
}
