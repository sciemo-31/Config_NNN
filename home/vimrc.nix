{ config, pkgs, ... }:  

{

  programs.vim = {
    enable = true;
    defaultEditor = true;

    plugins = with pkgs.vimPlugins; [
      nerdtree

    ];  

#Configuration de base de Vim
    extraConfig = ''
      set mouse=a
      set number
      set relativenumber
      set autoindent
      set smartindent
      set tabstop=2
      syntax enable
      set clipboard=unnamedplus
    '';
  };
}
