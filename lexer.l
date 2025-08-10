%{
#include "y.tab.h"
%}
%%
// C Keywords
"auto"      { return AUTO; }
"break"     { return BREAK; }
"case"      { return CASE; }
"char"      { return CHAR; }
"const"     { return CONST; }
"continue"  { return CONTINUE; }
"default"   { return DEFAULT; }
"do"        { return DO; }
"double"    { return DOUBLE; }
"else"      { return ELSE; }
"enum"      { return ENUM; }
"extern"    { return EXTERN; }
"float"     { return FLOAT; }
"for"       { return FOR; }
"goto"      { return GOTO; }
"if"        { return IF; }
"int"       { return INT; }
"long"      { return LONG; }
"register"  { return REGISTER; }
"return"    { return RETURN; }
"short"     { return SHORT; }
"signed"    { return SIGNED; }
"sizeof"    { return SIZEOF; }
"static"    { return STATIC; }
"struct"    { return STRUCT; }
"switch"    { return SWITCH; }
"typedef"   { return TYPEDEF; }
"union"     { return UNION; }
"unsigned"  { return UNSIGNED; }
"void"      { return VOID; }
"volatile"  { return VOLATILE; }
"while"     { return WHILE; }

// Operators
"++"        { return INCREMENT; }
"--"        { return DECREMENT; }
"+="        { return PLUS_ASSIGN; }
"-="        { return MINUS_ASSIGN; }
"*="        { return STAR_ASSIGN; }
"/="        { return SLASH_ASSIGN; }
"%="        { return PERCENT_ASSIGN; }
"=="        { return EQ; }
"!="        { return NE; }
"<="        { return LE; }
">="        { return GE; }
"&&"        { return AND; }
"||"        { return OR; }
"&="        { return BITAND_ASSIGN; }
"|="        { return BITOR_ASSIGN; }
"^="        { return BITXOR_ASSIGN; }
"<<="       { return SHL_ASSIGN; }
">>="       { return SHR_ASSIGN; }
"->"        { return ARROW; }
"<<"        { return SHL; }
">>"        { return SHR; }
"&"         { return BITAND; }
"|"         { return BITOR; }
"^"         { return BITXOR; }
"~"         { return BITNOT; }
"!"         { return NOT; }
"="         { return ASSIGN; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return STAR; }
"/"         { return SLASH; }
"%"         { return PERCENT; }
"<"         { return LT; }
">"         { return GT; }
"."         { return DOT; }
"?"         { return QUESTION; }
":"         { return COLON; }

// Punctuation
"("         { return LPAREN; }
")"         { return RPAREN; }
"["         { return LBRACKET; }
"]"         { return RBRACKET; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }
";"         { return SEMICOLON; }
","         { return COMMA; }
"#"         { return HASH; }

// Literals
\"([^\\\"]|\\.)*\"   { yylval.str = strdup(yytext); return STRING_LITERAL; }
\'([^\\\']|\\.)\'    { yylval.str = strdup(yytext); return CHAR_LITERAL; }
[0-9]+(\.[0-9]+)?    { yylval.str = strdup(yytext); return NUMBER; }

// Identifiers
[a-zA-Z_][a-zA-Z0-9_]* { yylval.str = strdup(yytext); return IDENTIFIER; }

// Comments
"//".*                { yylval.str = strdup(yytext); return SINGLE_LINE_COMMENT; }
"/*"([^*]|\*+[^*/])*\*+/" { yylval.str = strdup(yytext); return MULTI_LINE_COMMENT; }

// Preprocessor
"#".*                 { yylval.str = strdup(yytext); return PREPROCESSOR_DIRECTIVE; }

// Whitespace
[ \t\n]+              { /* skip whitespace */ }

// Unknown
.                     { /* ignore everything else or handle as error */ }
%%
