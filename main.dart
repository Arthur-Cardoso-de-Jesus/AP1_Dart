import 'dart:io';

import 'classes.dart';

void main() {
  // criando a biblitoeca
  var minhaBiblioteca = biblioteca();
  int opcao = 10;

  // Loop para formar um menu no terminal
  while (opcao > 0) {
    print('\n --- SISTEMA DE BIBLIOTECA --- ');
    print("Selecione a sua opção: \n 1-Add livro \n 2-listar \n 3-remover \n 0=Finalizar");
    opcao = int.parse(stdin.readLineSync()!);
    
    if (opcao == 1) {
      minhaBiblioteca.cadastrarLivro();
    }
    if (opcao == 2) {
      minhaBiblioteca.listarLivros();
    }
    if (opcao == 3) {
      String isbn = "";
      print("informe o ISBN");
      isbn = stdin.readLineSync()!;
      minhaBiblioteca.removerLivro(isbn);
      minhaBiblioteca.listarLivros();
    }
  }

  print(" --- ENCERRANDO SISTEMA DE BIBLIOTECA --- ");
 
}
