# Installation

To work on the exercises, you will need these pieces of software:

1. [`OPAM`, the OCaml Package manager](https://opam.ocaml.org/)

   See [Real World Ocaml, 2nd Ed.: Installation Instructions](https://dev.realworldocaml.org/install.html)
   for how to install and configure `OPAM` for your operating system.

2. The OCaml compiler

   See a list of available versions:

   ```bash
   opam switch
   ```

   If you already have a switch for OCaml 5.5, load it by running `opam switch <switch-name>`.
   Otherwise, create a new switch by running:

   ```bash
   opam switch create exercism 5.5.1
   ```

   The name `exercism` here is optional, but naming your switches is a good practice.

3. Install extended standard libraries and test libraries

   Run the following to install the dependencies required by this track:

   ```bash
   opam install base ounit2 qcheck react calendar ppx_deriving ppx_sexp_conv
   ```

   `base` is Jane Street's replacement for the standard library, which the concepts on this track teach.
   `ounit2` is the test library, and every exercise needs these two.
   A few practice exercises also use one of the others.

4. Install and use interactive shell (optional)

   A summary of [Setting up and using `utop`](https://dev.realworldocaml.org/install.html):

   ```bash
   opam install utop
   ```

   Create a new file named `.ocamlinit` in your home directory and add the following lines to it:

   ```ocaml
   #use "topfind";;
   #require "base";;
   open Base
   ```

5. Install tools in VS Code (optional)

   If you use VS Code:
   - Install the OCaml language server from [here](https://github.com/ocaml/ocaml-lsp).
   - Install the OCaml VS Code extension from [here](https://marketplace.visualstudio.com/items?itemName=ocamllabs.ocaml-platform), or search for `OCaml Platform` by Ocaml Labs.
