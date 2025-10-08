// Duas barras para comentar em linha 
/*
Barra, asterisco, asterisco,  barra para comentar em bloco
*/

/*
Vamos criar uma variavel para a velocidade do nosso Player 
Ela vai se chamar velocidade e vai receber o valor de 3
poi quero que o player pixes por clique 
*/

velocidade = 4.5


/*
Mas agora eu quero criar uma variavel que armazene a quantidade de pontos e vida
Os problemas são que: 1 eu quero que esta variável, seja acessivel para toddos os objetos (Para mostrar a quantidade de vida e de pontos)
Para isso. usaremos o objeto globa
Só que se criarmos \ variavel do mesmo jeito do que a variavel velocidade, toda vez que o objeto player for criado ele vai substituir o valor que estava anteriormente 
Exemplo: caso a quantidade de vida atual for 1  e recriarmos o player, a quantidade vai para 3 existencia de uma variáble global 
Então usaremos a função variable_global_exists()
Mas vamos ver a descrição dela
Para vermos as descrições das variaveis é só deixar o mouse da função 
Descrição da função:
function variable_global_exists(name: String) -> Boll
With this function you can check whether a global scope variable exists or not.
name the name of the global variable to check 
for (as a string)

Tradução 
a função variable_global_exists(nome da variável, unico parametro: valor do tipo String) retorno booleano (true ou false)
Com esta função voce consegue checar se a variavel global existe no escopo ou não
nome: representa o nome da variavel a qual voce deseja checar (como um texto)

Mas, só queremos checar se ela não existe
E como vamso usar a função if, ela apenas funciona 
se a condição ou o valor for verdadeira
Como o retorno que queremos da função é falsa 
teremos que usar algo que mude false para true 
e vice-versa
Como podemos fazer isto? é só colocar um sinal de !
Antes do valor/condição, então como ficaria a estrutura do if?
*/
if ! variable_global_exists("vidas"){
	//É agora criamos a variavel
	global.vidas = 3
}

//Vamos fazer a mesma coisa com a quantidade de pontos 
if ! variable_global_exists("pontos"){
	global.pontos = 0 
}
/*
Lembrando que este só ira funcionar quando uma nova instancia for criada 
*/