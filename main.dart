import 'dart:io';

void main() {
  print("Qual a sua altura?");
  String? inputAltura = stdin.readLineSync();
  double altura = parseToDouble(inputAltura);
  
  print("Qual o seu peso?");
  String? inputPeso = stdin.readLineSync();
  double peso = parseToDouble(inputPeso);

  double imc = peso/(altura*altura);
  
  if(imc < 18.5){
    print("ABAIXO DO PESO");
  } else if((imc > 18.5) && (imc <= 24.9)){
    print("PESO NORMAL");
  } else if((imc >= 25 ) && (imc <= 29.9)){
    print("SOBREPESO");
  } else if((imc >= 30 ) && (imc <= 34.9)){
    print("OBESIDADE GRAU I");
  } else if((imc >= 35 ) && (imc <= 39.9)){
    print("OBESIDADE GRAU II");
  } else if(imc >= 40){
    print("OBESIDADE GRAU III");
  }   
}

double parseToDouble(String? valor){
  if (valor != null) {
    try {
      double valorDouble = double.parse(valor);
      return valorDouble;
    } catch (e) {
      print("Erro: Digite um número válido!");
    }
  } else {
    print("nenhum valor digitado");
  }
  return 0;
}
