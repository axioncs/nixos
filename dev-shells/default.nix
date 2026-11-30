rec {
  default = {
    path = ./empty;
    description = "Empty development environment";
  };
  bigdata = {
    path = ./bigdata;
    description = "Hadoop/Kafka development environment";
  };
  c-cpp = {
    path = ./c-cpp;
    description = "C/C++ development environment";
  };
  go = {
    path = ./go;
    description = "Go development environment";
  };
  java = {
    path = ./java;
    description = "Java development environment";
  };
  jupyter = {
    path = ./jupyter;
    description = "Jupyter development environment";
  };
  latex = {
    path = ./latex;
    description = "LaTeX development environment";
  };
  ml = {
    path = ./ml;
    description = "Machine learning and bioinformatics environment";
  };
  nix = {
    path = ./nix;
    description = "Nix flake development environment";
  };
  node = {
    path = ./node;
    description = "Node.js development environment";
  };
  office = {
    path = ./office;
    description = "LibreOffice environment for office-lab coursework";
  };
  python = {
    path = ./python;
    description = "Python development environment";
  };
  python-ds = {
    path = ./python-ds;
    description = "Python data-science environment (numpy, pandas, scikit-learn, web scraping, Positron)";
  };
  r = {
    path = ./r;
    description = "R development environment";
  };
  r-ds = {
    path = ./r-ds;
    description = "R data-science environment (tidyverse, statmod, extraDistr, Positron)";
  };
  rust = {
    path = ./rust;
    description = "Rust development environment (fenix stable toolchain)";
  };
  shell = {
    path = ./shell;
    description = "Shell script development environment";
  };
  sql = {
    path = ./sql;
    description = "SQL and database development environment";
  };
  typst = {
    path = ./typst;
    description = "Typst development environment";
  };
  web = {
    path = ./web;
    description = "Web programming and web-scraping environment";
  };

  # Aliases
  c = c-cpp;
  cpp = c-cpp;
}
