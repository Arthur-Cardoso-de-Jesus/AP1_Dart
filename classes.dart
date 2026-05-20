
import 'dart:io';


class Livro {
  String titulo;
  String autor;
  String descricao;
  double valor;
  String isbn;

  // Construtor
  Livro({
    required this.valor,
    required this.titulo,
    required this.autor,
    required this.isbn,
    required this.descricao,
  });
}

class biblioteca {
  List<Livro> acervo = [];

  //Cadastrar Livros
  void cadastrarLivro() {
    print("\n-- Adcionar livro --");
    String titulo = "";
    double valor = 0;
    String isbn = "";
    String autor = "";
    String descricao = "";

    print("\n Digite o nome:");
    titulo = stdin.readLineSync()!;
    print("\n Digite o autor:");
    autor = stdin.readLineSync()!;
    print("\n Digite o valor (Somente numeros):");
    valor = double.parse(stdin.readLineSync()!);
    print("\n Digite o isbn:");
    isbn = stdin.readLineSync()!;
    print("\n Digite a descrição:");
    descricao = stdin.readLineSync()!;

    Livro novoLivro = Livro(
      autor: autor, descricao: descricao,titulo: titulo, valor: valor, isbn: isbn);
    
    print(novoLivro);
    acervo.add(novoLivro);
    print(' Livro "${novoLivro.titulo}" cadastrado com sucesso! :)');
  }


  // Remover livros
  void removerLivro(String isbnRemover) {
    //
    int index = acervo.indexWhere((livro) => livro.isbn == isbnRemover);

    if (index != -1) {
      String tituloRemovido = acervo[index].titulo;
      acervo.removeAt(index);
      print('Livro "$tituloRemovido" removido da biblioteca.');
    } else {
      // Se não achou
      print('Erro: Nenhum livro encontrado com o isbn: $isbnRemover.');
    }
  }

  // Listar livros
  void listarLivros() {
    print('\n --- ACERVO DA BIBLIOTECA --- ');

    // Verifica se a lista está vazia
    if (acervo.isEmpty) {
      print('A biblioteca está totalmente vazia no momento.');
      return; // O 'return' encerra o método aqui mesmo
    }

    // O 'for' passa por cada livro dentro da lista 'acervo'
    for (var livro in acervo) {
      print('ISBN: ${livro.isbn} | Título: ${livro.titulo}');
      print(
        '   Autor: ${livro.autor} | Descrição: ${livro.descricao} | Valor: ${livro.valor}',
      );
      print('--------------------------------------------------');
    }
    print('\n'); // Dá um espaço no final
  }
}
