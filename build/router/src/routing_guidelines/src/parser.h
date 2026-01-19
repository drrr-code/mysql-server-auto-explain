/* A Bison parser, made by GNU Bison 3.5.1.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2020 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* Undocumented macros, especially those whose name start with YY_,
   are private implementation details.  Do not rely on them.  */

#ifndef YY_YY_HOME_DINGR_PROGRAM_MYSQL_SERVER_AUTO_EXPLAIN_TRUNK_BUILD_ROUTER_SRC_ROUTING_GUIDELINES_SRC_PARSER_H_INCLUDED
# define YY_YY_HOME_DINGR_PROGRAM_MYSQL_SERVER_AUTO_EXPLAIN_TRUNK_BUILD_ROUTER_SRC_ROUTING_GUIDELINES_SRC_PARSER_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 1
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token type.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    T_END = 0,
    T_ERROR = 258,
    T_EOL = 259,
    T_DASH = 260,
    T_PLUS = 261,
    T_STAR = 262,
    T_SLASH = 263,
    T_PERCENT = 264,
    T_LPAREN = 265,
    T_RPAREN = 266,
    T_GT = 267,
    T_LT = 268,
    T_GE = 269,
    T_LE = 270,
    T_EQ = 271,
    T_NE = 272,
    T_IN = 273,
    T_LIKE = 274,
    T_NOT = 275,
    T_AND = 276,
    T_OR = 277,
    T_COMMA = 278,
    T_TRUE = 279,
    T_FALSE = 280,
    T_NULL = 281,
    T_IDENTIFIER = 282,
    T_VARREF = 283,
    T_STRING = 284,
    T_ROLE = 285,
    T_NUMBER = 286,
    T_FUNCTION = 287
  };
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
union YYSTYPE
{

  double num;
  std::string_view str{};
  routing_guidelines::Exp_info exp;
  routing_guidelines::List_info* list;
  const routing_guidelines::rpn::Function_definition* func;


};
typedef union YYSTYPE YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif

/* Location type.  */
#if ! defined YYLTYPE && ! defined YYLTYPE_IS_DECLARED
typedef struct YYLTYPE YYLTYPE;
struct YYLTYPE
{
  int first_line;
  int first_column;
  int last_line;
  int last_column;
};
# define YYLTYPE_IS_DECLARED 1
# define YYLTYPE_IS_TRIVIAL 1
#endif



int yyparse (routing_guidelines::Rules_parser* rp);

#endif /* !YY_YY_HOME_DINGR_PROGRAM_MYSQL_SERVER_AUTO_EXPLAIN_TRUNK_BUILD_ROUTER_SRC_ROUTING_GUIDELINES_SRC_PARSER_H_INCLUDED  */
