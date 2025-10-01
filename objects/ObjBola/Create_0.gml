//Começo criando uma variavel de velocidade 
velocidade = 3

//Depois crio variaveis de direção 
//direcaoVertical = 0
//direcaoHorizontal = 0
/*

Só que tem um erro 
AS direções só começão em zero, quando eu estou no inicio do jogo, ou seja 
Apenas quando a bola está sobre o player, para concertar isto, vamos verificar se já um player abaixo da bola, lembrando que por estar no create, irá apenas funcionar apenas quando for criada 
Mas para chegar se há um player abaixo, teremos que usar uma função 
No caso , uma que verifica se há ou não, um objeto abaixo, que é a função place_meeting()
Descrição:
function place_meeting(x: Real, y: Real, obj: Id. tileMapElement OR asset.GMObject OR id. Instance OR Constant. All OR Array) -> Bool
instance or all instances of an object 
using the collision mask of the instance that runs the code for the check.
X the x position to check.
Y the y position to check.
obj the instance or object to check for.

Função place_meeting(x: valor real, y valor real, obj: ID. Elemneto do TileMap ou imagem do Asset ou Id da instancia ou Constante Todos objetos ou vetor de objetos ) retorno booleano 
Coma está função, voce consegue checar a posição para uma colisão com outra instancia ou todas as instances de um objeto(Ou seja, uma instancia especifica ou com o tipo daquela instancia)
X A posição do x queira checar
Y A posição do y que queira checar
obj A instancia ("Ser") ou o objeto("tipo")para checar

*/
//"Jeito certo"


if place_meeting(x, y + 10, objPlayer){
	direcaoVertical = 0
	direcaoHorizontal = 0
}
/*
//E também queremos que toda vez que o player perca
Seja criado uma bolinha no centro do player 
*/



//Variavel para validar se ele está no re/inicio do jogo
//se a variável não existir, inicia ela como false

if ! variable_global_exists("isStart"){
	global.isStart = false
}
else{
	globalisStart = false
}
