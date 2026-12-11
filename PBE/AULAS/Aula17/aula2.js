const busca = require('./aula1') // permite que eu utilize a função exportada na arquivo citada.

function buscarPorId(maquinas, id) {
    const encontrada = maquinas.find((m) => m.id === id); // O find serve para procurar; dentro do parâmetro inserimos uma váriavel "m" e implicamos dizendo que o m.id precisa obrigatoriamente der igual ao id que procuro.
    return encontrada ?? null; // a função ?? serve para comparar as duas "variáveis" e retorna uma ou outra. essa função se asemelha a ||.

} 

const lista = busca.carregarDados();

const busca1 = buscarPorId(lista, 2);
console.log("Busca ID 2:", busca1 ? busca1.nome : "Maquina encontrada."); // Cria uma variável para armazenar a função e printar a mensagem presente no console.log

const busca2 = buscarPorId(lista, 99);
console.log("Busca ID 99:", busca2 ? busca2.nome : "Maquina nao encontrada."); // Cria uma variável para armazenar a função e printar a mensagem presente no console.log, porém neste exemplo irá ocorrer um erro, pois o ID 99 não está presente no arquivo JSON
