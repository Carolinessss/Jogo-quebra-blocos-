/*
Primeiro, no inicio do jogo a bola vai acompanhar o player
Por enquanto, vamos apenas checar se as condições são iguais a zero 
Se sim, Vamos seguir o player 
*/
/* Jeito "errado" de vefificar o inicio do jogo 
if direcaoHorizontal == 0 and direcaoVertical == 0{
	x = objPlayer.x
}
*/
//E para começar o jogo, vamos adicionar  a tecla W ou seta para cima 
//Mas, temos que fazer uma validação para isto, entção vamos criar uma variavel


// jeito "certo"
//Então caso o jogo não esteja iniciado, iremos seguir o player 
//E esperar a tecla para cima ser apertada 
if !global.isStart{
	x = objPlayer.x
	y = objPlayer.y -10
	direcaoVertical = 0
	direcaoHorizontal = 0
	if keyboard_check(vk_up) or keyboard_check(ord("W")){
		//Assim que aoertado, iniciamos o jogo
		global.isStart = true 
		direcaoVertical = -1
		
		/* vamos calcular se estamos na esquerda ou na direita da sala
		A partir do meio da sala
		para calcular o meio, pegamos a largura da sala e dividimos 
		por dois, ou seja, calculamos a metadade 
		Se eu estiver antes da metade(o meu X é menor que a metade da sala) estou na esquerda, portanto a bola irá para direita 
		se eu estiver no meio ou depois da metade da largura (meu X é igual ou maior que a metade da largura), estou na direita portanto a bola irá para esquerda
		*/
		if x < room_width / 2{
			direcaoHorizontal = 1
		}
		else{
			direcaoHorizontal = -1
		}
	}
}
else{
	/*
	//Se começou o jogo primeiro vamos criar as rebatidas da bola
	Para isto a função place_meeting()
	Só que desta vez, verificando se há colisão das paredes ou com o player
	Então, dependendo de onde a bola bater, ela ira na direção oposta 
	Ou seja, se bater na direita no objColisao, ela vai para esquerda
	Sebater encima, vai para baixo 
	E por fim, se ela estiver indo para baixo e colidir com o player, ela volta a subir 
	Explicação da função place_meeting: objBola.create linha 18
	*/

	//Verificar a Colisao na esquerda
	if place_meeting(x - 3,y,objColisao){
	direcaoHorizontal = 1	
	}
	//Verificar a colisao na direita
	if place_meeting(x + velocidade, y, objColisao){
	direcaoHorizontal = -1
	}

	//verificar colisão acima 
	if place_meeting(x, y - velocidade, objColisao){
		direcaoVertical = 1
	
	}

	//Com o objPlayer
	if place_meeting(x, y + velocidade, objPlayer){
	    direcaoVertical = - 1
	}
	
	//Começo da destruição dos blocos
	/*
	Nós queremos que, toda vez que eu acertar um bloco
	Iremos mandar a bolinha para outro lado e destruiremos o bloco que acretamos
	Mas como até agora nós apenas verificamos com o "tipo", não importava com qual instancia eu fiz colisão 
	Só que agora, queremos destruir uma instancia especifica
	Para isto, nós temos que, verificar se aconteceu uma colisão
	E se aconteceu, vamos pegar a indentificação daquela instancia e destrui-la 
	Para isto, usaremos a função instance_place()
	Dscrição da função:
	function instance_place(x,: Real, y: Real, obj: Id. TileMapElement OR asset. GMObject OR constant.All OR Array) -> Id. Instance
	with this function you can check a position for a collision with another instance or all instances of an object using the collision mask of the instance that runs the code for the check.
	x the x position to check for instances. 	
	y the y position to check for instances.
	obj the object to check for instances of.
	
	tradução:
	Função instance_place(z: valor real, y: valor real obj: Id. do
	elemento do TileMap ou uma imagem do asset. ou um objeto, constante todods os obejetos ou um vetor de objetos) retorno é o ID da instancia Com esta função, voce consegue checar uma posição para 
    




//No fim soma a direções em suas respectivas vezes 
//a velocidade

x += direcaoHorizontal * velocidade 
y += direcaoVertical * velocidade 