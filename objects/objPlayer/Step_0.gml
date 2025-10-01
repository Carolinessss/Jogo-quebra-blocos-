/*
Vamos começar criando a movimentação do player
Para isto usaremos ua função que retorna verdadeira ou falso a partir 
De qual tecla eu passei 
Esta função é a keyboard_check():
Descrição dela:
function keyboard_check(Key: Constant. Virtualkey OR Real) -> Boll
With this fuction you can check to see if a key is held down or not. 
key the key to check the down state of.

Tradução:
Função keyboard_check(tecla: Constante. tecla ou valor real(decimal)) retorno booleano 
Com esta esta função voce consegue checar se a tecla esta sendo segurada ou não 
tecla: Tecla a qual voce deseja checar se foi apertada 

No nosso caso, queremos que funcione tanto com assetas 
Quanto com o WASD
Para as setas é bem simples, pois qualquer tecla que não for relacionado a lingua (letras e acentos) pode ser encontrado com vk_eo nome da tecla em ingles 
exp:
alt = vk_alt
ctrl = pode ser tanto o esquerdo(vk_lcontrol) tanto o direito (vk_rcontrol) ou os dois (vk_control)
esc = vk_escape

Para fazer as leituras das letras, iremos usar outra função do ord()
Descrição do ord():
fuction ord(string: String) -> Real
this fuction takes a single character input string and returns the Unicode (UTF8) value for that character.
string the string with to find the Unicode code.

Tradução:
Função ord(texto: vslor string) retorno real
Esta função pega um caracter unico, insere uma string e retorna um valor unicode(UTF8) para aquele caracter (basicamente a posição dele no teclado)
texto: se refere ao texto que queria achar um código no tipo unicode 
E assim como no teclado, as letras tem que ser colocadas em caixa alta 



E como queremos que ele ande com as duas posições(setas e letras) teremos que colocar um codição de 1 ou outro 
Sabendo disso, qual operador teremos que utilizar? or 
Exp
if keyboard_check(vk_left) or keyboard_check(ord("A"))

Mas como a função keyboard_check() possui retorno, podemos armazenalo, pois exeto quando o retorno é vazio ou indefinido, podemos armazena-lo
Por isso criaremos variaveis teclaEsc e teclaDir que irão receber o retorno das funções keyboard_check
****Lembrando que true e false´podem ser 1 e 0 respectivamente 

*/
teclaEsq =  keyboard_check(vk_left) or keyboard_check(ord("A"))
teclaDir =  keyboard_check(vk_right) or keyboard_check(ord("D"))

/*
Configuramos as teclas, agora falta definirmos para qual direção vai cada tecla 
Nós sabemos que nosso player apenas se movimenta para esquerada e para direita 
ou seja, ele se move na horizental 
Se ele se move na horizontal, qual o valor que iremos mexer 
no X ou y? No X
Sabendo disso, nós apenas temos que definir qual tecla almenta este valor, e qual diminui
******Lembrando que o jogo funciona que nem em matrizes ou tabela do excel, ou seja, o menor ponto visivel é 0 e o maior é o tamanho do jogo/camera tanto no x, quanto no y
Se quisermos ir para a esquerda devemos aumentar ou diminuir o valor?  Diminuir 
E para direita devemos ? aumentar 
Para fins de entendimento, iremos usar uma variavel que recebe o valor de ambas variaveis sendo que a teclaEsq sempre sera negativa e a teclaDir positiva e aos fins iremos multiplicar o resultado das dua variaveis pela velocida
ou seja, se apertamos apenas para a esquerda , o valor da variavel ficara -3, e caso apertemos para direita, ficara +3
E caso as sejam apertadas, resutara em 0, não movendo o player 
*/
// criandoa variavel para armazenar a movimentação
//***** Lembrando que assim como na matemática, ao utilizar parentese "()", o que está dentro deles, será realizado antes do que está fora 

movimentacao = (- teclaEsq + teclaDir) * velocidade 
//Por fim, iremos somar o valor da movimentacao ao valor de x 
x += movimentacao 
/*
Para evitar que o player saia pelas laterais, iremos usar denovo a função place_meeting()
*/
//Se somando o player sai, então eu subtraio o valor anterior
if place_meeting(x + movimentacao, y, objColisao){
	x -= movimentacao
}




