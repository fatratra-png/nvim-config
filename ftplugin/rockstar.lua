vim.bo.commentstring = "# %s"
-- Les erreurs de rockstar ne citent pas le fichier : `echo` le donne à %P
vim.bo.makeprg = "(echo %:S; rockstar %:S)"
vim.bo.errorformat = "%-P%f,%.%# at line %l col %c: %m"
