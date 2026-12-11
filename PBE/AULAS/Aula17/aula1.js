const fs = require('node:fs'); // Importa a biblioteca nativa do node (fs) com auxilio do require
const path = require("node:path"); // Importa a biblioteca nativa do node (path) com auxilio do require


const CAMINHO_ARQUIVO = path.join(__dirname, 'maquinas.json'); // Utiliza o path.join para informar ao computador que o arquivo está no mesmo diretório e se chama "maquinas.json"

function carregarDados() {

    try{
            if(!fs.existsSync(CAMINHO_ARQUIVO)){
            console.warn("aviso: 'maquinas.json' não encontrado. Iniciando lista vasia");
            return[];
        } // O try/catch é essencial para mesmo que o programa apresente erro, ele continua rodando e não aconteça um problema no sistema. O if tem função de verificar se o arquivo existe, então no codigo diz: "se o arquivo "CAMINHO_ARQUIVO" não existir, ele irá exibir a mensagem que está dentro do console.warn e retornará ao usuário uma array vazia"

        const texto = fs.readFileSync (CAMINHO_ARQUIVO, 'utf-8') // cria uma variável "texto" que vai ler o arquivo e sincronizar o arquivo na máquina. O utf-8 faz a maquina ler o arquivo como texto e codificar a norma que o computador entende.

        if(!texto.trim()){
            return [];
        }// Se tiver um espaço vazio dentro da array, essa linha tem a função de descartar esse espaço e retornar uma linha formatada corretamente.

        return JSON.parse(texto); // Lê o texto presente no JSON e transforma em javaScript
    } catch (erro){
        console.error("erro critico ao carregar dados:", error.message);  
        return[];
    }// Se todo o try der errado, o catch executa apresentando uma mensagem de erro
   
} 

const dados = carregarDados(); // a função "carregarDados()" passa a se chamar "dados"
console.log("maquinas carregadas com sucesso:", dados.length); //  Apresenta uma mensagem de quantas máquinas foram carregadas usando o dados.length para mostrar o número de máquinas.

module.exports = {
    carregarDados
} // permite que exporte essa função e eu possa usala em outros arquivos presentes na pasta 