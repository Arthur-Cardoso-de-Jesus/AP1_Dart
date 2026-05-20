import 'dart:io';

import 'classes.dart';

void main() {
  // criando a biblitoeca
  var minhaBiblioteca = biblioteca();
  int opcao = 10;

  // Loop para formar um menu no terminal
  while (opcao > 0) {
    print('\n --- SISTEMA DE BIBLIOTECA --- ');
    print("Selecione a sua opção: 1=Add livro 2-listar 3-remover 0=Finalizar");
    opcao = int.parse(stdin.readLineSync()!);
    
    if (opcao == 1) {
      minhaBiblioteca.cadastrarLivro();
    }
    if (opcao == 2) {
      minhaBiblioteca.listarLivros();
    }
    if (opcao == 3) {
      int isbn = 0;
      print("informe o ISBN");
      isbn = int.parse(stdin.readLineSync()!);
      minhaBiblioteca.removerLivro(isbn);
      minhaBiblioteca.listarLivros();
    }
  }
 
}
