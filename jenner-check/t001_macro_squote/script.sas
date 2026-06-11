/*---------------------------------------------------------------------
jenner-check bundle: t001_macro_squote
Source: Macro/squote.sas  (coginition-workshops/ts-sas-legacy-codebase)

Exercises the repository's %squote macro: it wraps an argument in single
quotes, doubling any embedded single quote so the result is always
balanced. The macro logic below is taken verbatim from Macro/squote.sas
(the descriptive header comment is shown above the definition rather than
between the macro name and its parameter list). The calls beneath it are
drawn from the macro's own Usage block.
---------------------------------------------------------------------*/

/* Wrap the argument in single quotes. */
%macro squote(VALUE);
%unquote(%str(%')%qsysfunc(tranwrd(%superq(value),%str(%'),''))%str(%'))
%mend;

/* --- exercises drawn from the squote.sas Usage block --- */

%let r0 = %squote();
%put NOTE: empty value -> &r0;

%let r1 = %squote(foo);
%put NOTE: literal text -> &r1;

%let mvar = bar;
%let r2 = %squote(&mvar);
%put NOTE: resolved macro variable -> &r2;

%let mvar = %bquote(P.J. O%str(%')Briens);
%let r3 = %squote(&mvar);
%put NOTE: embedded apostrophe (doubled, balanced) -> &r3;
